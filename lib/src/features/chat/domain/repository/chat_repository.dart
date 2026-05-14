import '../entities/chat_entity.dart';
import '../entities/message_entity.dart';

abstract interface class ChatRepository {
  Stream<List<ChatEntity>> watchChats({required String uid});

  Stream<List<MessageEntity>> watchMessages({required String chatId, int limitMessages});

  Future<List<MessageEntity>> loadOlderMessages({
    required String chatId,
    required int beforeCreatedAtMillis,
    int limit,
  });

  Future<void> sendMessage({
    required String senderId,
    required String receiverId,
    required String text,
    required String senderDisplayName,
    String? senderPhotoUrl,
    required String receiverDisplayName,
    String? receiverPhotoUrl,
  });

  Future<void> markMessagesSeen({required String chatId, required String currentUid});

  Future<void> ensureChat({required String currentUid, required String otherUid});
}
