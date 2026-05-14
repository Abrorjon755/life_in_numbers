import 'dart:async' show StreamSubscription;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/message_entity.dart';
import '../../domain/error/chat_exceptions.dart';
import '../../domain/usecase/ensure_chat_use_case.dart';
import '../../domain/usecase/load_older_messages_use_case.dart';
import '../../domain/usecase/mark_messages_seen_use_case.dart';
import '../../domain/usecase/send_message_use_case.dart';
import '../../domain/usecase/watch_messages_use_case.dart';
import 'chat_cubit_state.dart';

typedef _ChatOpenParamsRecord = ({
  String chatId,
  String currentUid,
  String otherUid,
  String senderDisplayName,
  String? senderPhotoUrl,
  String receiverDisplayName,
  String? receiverPhotoUrl,
});

final class ChatCubit extends Cubit<ChatCubitState> {
  ChatCubit({
    required WatchMessagesUseCase watchMessagesUseCase,
    required SendMessageUseCase sendMessageUseCase,
    required EnsureChatUseCase ensureChatUseCase,
    required MarkMessagesSeenUseCase markMessagesSeenUseCase,
    required LoadOlderMessagesUseCase loadOlderMessagesUseCase,
  }) : _watchMessagesUseCase = watchMessagesUseCase,
       _sendMessageUseCase = sendMessageUseCase,
       _ensureChatUseCase = ensureChatUseCase,
       _markMessagesSeenUseCase = markMessagesSeenUseCase,
       _loadOlderMessagesUseCase = loadOlderMessagesUseCase,
       super(const ChatCubitState());

  final WatchMessagesUseCase _watchMessagesUseCase;
  final SendMessageUseCase _sendMessageUseCase;
  final EnsureChatUseCase _ensureChatUseCase;
  final MarkMessagesSeenUseCase _markMessagesSeenUseCase;
  final LoadOlderMessagesUseCase _loadOlderMessagesUseCase;

  StreamSubscription<List<MessageEntity>>? _subscription;
  final List<MessageEntity> _streamMessages = <MessageEntity>[];
  final List<MessageEntity> _olderMessages = <MessageEntity>[];
  _ChatOpenParamsRecord? _params;
  bool _busyOlder = false;

  Future<void> openChat({
    required String chatId,
    required String currentUid,
    required String otherUid,
    required String senderDisplayName,
    String? senderPhotoUrl,
    required String receiverDisplayName,
    String? receiverPhotoUrl,
  }) async {
    await _subscription?.cancel();
    _subscription = null;
    _streamMessages.clear();
    _olderMessages.clear();
    _busyOlder = false;
    _params = (
      chatId: chatId,
      currentUid: currentUid,
      otherUid: otherUid,
      senderDisplayName: senderDisplayName,
      senderPhotoUrl: senderPhotoUrl,
      receiverDisplayName: receiverDisplayName,
      receiverPhotoUrl: receiverPhotoUrl,
    );
    emit(
      state.copyWith(
        status: .loading,
        action: .open,
        messages: const <MessageEntity>[],
        loadingOlder: false,
        hasMoreOlder: true,
        errorMessage: null,
      ),
    );
    try {
      await _ensureChatUseCase(chatId: chatId, currentUid: currentUid, otherUid: otherUid);
      await _markMessagesSeenUseCase(chatId: chatId, currentUid: currentUid);
    } on ChatNotFriendsException catch (e) {
      emit(state.copyWith(status: .error, action: .open, errorMessage: e.toString()));
      return;
    } on ChatAccessDeniedException catch (e) {
      emit(state.copyWith(status: .error, action: .open, errorMessage: e.toString()));
      return;
    } on Object catch (e) {
      emit(state.copyWith(status: .error, action: .open, errorMessage: e.toString()));
      return;
    }

    _subscription = _watchMessagesUseCase(chatId: chatId).listen(
      (List<MessageEntity> list) {
        _streamMessages
          ..clear()
          ..addAll(list);
        _publish();
      },
      onError: (Object error, _) {
        emit(state.copyWith(status: .error, action: .open, errorMessage: error.toString()));
      },
    );
  }

  Future<void> send(String rawText) async {
    final _ChatOpenParamsRecord? params = _params;
    if (params == null) {
      return;
    }
    if (state.status.isLoading && state.action == .send) {
      return;
    }
    final String trimmed = rawText.trim();
    if (trimmed.isEmpty) {
      return;
    }
    emit(state.copyWith(status: .loading, action: .send, errorMessage: null));
    try {
      await _sendMessageUseCase(
        senderId: params.currentUid,
        receiverId: params.otherUid,
        text: trimmed,
        senderDisplayName: params.senderDisplayName,
        senderPhotoUrl: params.senderPhotoUrl,
        receiverDisplayName: params.receiverDisplayName,
        receiverPhotoUrl: params.receiverPhotoUrl,
      );
      emit(state.copyWith(status: .success, action: .none));
    } on ChatMessageEmptyException catch (e) {
      emit(state.copyWith(status: .error, action: .send, errorMessage: e.toString()));
    } on ChatNotFriendsException catch (e) {
      emit(state.copyWith(status: .error, action: .send, errorMessage: e.toString()));
    } on ChatAccessDeniedException catch (e) {
      emit(state.copyWith(status: .error, action: .send, errorMessage: e.toString()));
    } on Object catch (e) {
      emit(state.copyWith(status: .error, action: .send, errorMessage: e.toString()));
    }
  }

  Future<void> loadOlder() async {
    final _ChatOpenParamsRecord? params = _params;
    if (params == null || state.loadingOlder || !state.hasMoreOlder || state.messages.isEmpty || _busyOlder) {
      return;
    }
    _busyOlder = true;
    const int kBatch = 30;
    final int beforeMillis = state.messages.first.createdAt.millisecondsSinceEpoch;
    emit(state.copyWith(loadingOlder: true, action: .loadOlder));
    try {
      final List<MessageEntity> older = await _loadOlderMessagesUseCase(
        chatId: params.chatId,
        beforeCreatedAtMillis: beforeMillis,
        limit: kBatch,
      );
      if (older.isEmpty) {
        emit(state.copyWith(loadingOlder: false, hasMoreOlder: false, action: .none));
      } else {
        final Set<String> existing = state.messages.map((MessageEntity e) => e.messageId).toSet();
        final List<MessageEntity> fresh = older.where((MessageEntity m) => !existing.contains(m.messageId)).toList();
        if (fresh.isEmpty) {
          emit(state.copyWith(loadingOlder: false, hasMoreOlder: false, action: .none));
        } else {
          _olderMessages.insertAll(0, fresh);
          _publish();
          emit(state.copyWith(loadingOlder: false, hasMoreOlder: older.length >= kBatch, action: .none));
        }
      }
    } on Object catch (e) {
      emit(state.copyWith(loadingOlder: false, status: .error, errorMessage: e.toString()));
    }
    _busyOlder = false;
  }

  void _publish() {
    final Map<String, MessageEntity> byId = <String, MessageEntity>{};
    for (final MessageEntity m in _olderMessages) {
      byId[m.messageId] = m;
    }
    for (final MessageEntity m in _streamMessages) {
      byId[m.messageId] = m;
    }
    final List<MessageEntity> merged = byId.values.toList()
      ..sort((MessageEntity a, MessageEntity b) => a.createdAt.compareTo(b.createdAt));
    emit(state.copyWith(status: .success, action: .none, messages: merged, errorMessage: null));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    _subscription = null;
    _params = null;
    _streamMessages.clear();
    _olderMessages.clear();
    await super.close();
  }
}
