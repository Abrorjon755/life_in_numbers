import 'dart:async' show StreamSubscription;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/chat_entity.dart';
import '../../domain/usecase/watch_chats_use_case.dart';
import 'chat_list_cubit_state.dart';

final class ChatListCubit extends Cubit<ChatListCubitState> {
  ChatListCubit({required WatchChatsUseCase watchChatsUseCase})
    : _watchChatsUseCase = watchChatsUseCase,
      super(const ChatListCubitState());

  final WatchChatsUseCase _watchChatsUseCase;

  StreamSubscription<List<ChatEntity>>? _subscription;

  void listenChats({required String uid}) {
    if (uid.isEmpty) {
      return;
    }
    _subscription?.cancel();
    emit(state.copyWith(status: .loading, action: .listen, errorMessage: null));
    _subscription = _watchChatsUseCase(uid: uid).listen(
      (List<ChatEntity> chats) => emit(state.copyWith(status: .success, action: .listen, chats: chats)),
      onError: (Object error, _) =>
          emit(state.copyWith(status: .error, action: .listen, errorMessage: error.toString())),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    await super.close();
  }
}
