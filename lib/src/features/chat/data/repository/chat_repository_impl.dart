import 'package:firebase_core/firebase_core.dart';

import '../../domain/entities/chat_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/error/chat_exceptions.dart';
import '../../domain/repository/chat_repository.dart';
import '../../domain/utils/chat_id.dart';
import '../datasources/remote/chat_remote_data_source.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

final class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl({required ChatRemoteDataSource remote}) : _remote = remote;

  final ChatRemoteDataSource _remote;

  @override
  Stream<List<ChatEntity>> watchChats({required String uid}) =>
      _remote.watchUserChats(uid).map((List<ChatModel> rows) => rows.map((ChatModel m) => m.toEntity()).toList());

  @override
  Stream<List<MessageEntity>> watchMessages({required String chatId, int limitMessages = 50}) => _remote
      .watchMessages(chatId: chatId, limit: limitMessages)
      .map((List<MessageModel> rows) => rows.map((MessageModel m) => m.toEntity()).toList());

  @override
  Future<List<MessageEntity>> loadOlderMessages({
    required String chatId,
    required int beforeCreatedAtMillis,
    int limit = 30,
  }) async {
    try {
      final List<MessageModel> rows = await _remote.loadOlderMessages(
        chatId: chatId,
        beforeCreatedAtMillis: beforeCreatedAtMillis,
        limit: limit,
      );
      return rows.map((MessageModel m) => m.toEntity()).toList();
    } on FirebaseException catch (e) {
      throw ChatAccessDeniedException(e.message ?? e.code);
    }
  }

  @override
  Future<void> sendMessage({
    required String senderId,
    required String receiverId,
    required String text,
    required String senderDisplayName,
    String? senderPhotoUrl,
    required String receiverDisplayName,
    String? receiverPhotoUrl,
  }) async {
    try {
      await _remote.sendMessage(
        senderId: senderId,
        receiverId: receiverId,
        text: text,
        senderDisplayName: senderDisplayName,
        senderPhotoUrl: senderPhotoUrl,
        receiverDisplayName: receiverDisplayName,
        receiverPhotoUrl: receiverPhotoUrl,
      );
    } on FirebaseException catch (e) {
      throw ChatAccessDeniedException(e.message ?? e.code);
    }
  }

  @override
  Future<void> markMessagesSeen({required String chatId, required String currentUid}) async {
    try {
      await _remote.markMessagesSeen(chatId: chatId, currentUid: currentUid);
    } on FirebaseException catch (e) {
      throw ChatAccessDeniedException(e.message ?? e.code);
    }
  }

  @override
  Future<void> ensureChat({required String currentUid, required String otherUid}) async {
    try {
      final String chatId = buildDeterministicChatId(currentUid, otherUid);
      await _remote.ensureChat(chatId: chatId, currentUid: currentUid, otherUid: otherUid);
    } on FirebaseException catch (e) {
      throw ChatAccessDeniedException(e.message ?? e.code);
    }
  }
}
