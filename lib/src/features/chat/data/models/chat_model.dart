import '../../domain/entities/chat_entity.dart';

final class ChatModel {
  const ChatModel({
    required this.chatId,
    required this.otherUid,
    required this.otherDisplayName,
    this.otherPhotoUrl,
    this.lastMessage,
    this.lastMessageSenderId,
    this.createdAtMillis,
    this.unreadCount = 0,
  });

  factory ChatModel.fromUserChatsSnapshot({
    required String chatDocId,
    required Map<String, Object?> raw,
    required String currentUid,
  }) {
    final String otherUid =
        ChatModel.readString(raw['otherUid']) ?? ChatModel.peerFromChatDocId(chatDocId, currentUid) ?? '';
    final String dn = ChatModel.readString(raw['otherDisplayName']) ?? otherUid;
    final int unread = ChatModel.asInt(raw['unreadCount']);
    final int? tsMillis = ChatModel.maybeMillis(raw['lastMessageTimestamp']);

    return ChatModel(
      chatId: ChatModel.readString(raw['chatId']) ?? chatDocId,
      otherUid: otherUid,
      otherDisplayName: dn,
      otherPhotoUrl: ChatModel.readString(raw['otherPhotoUrl']),
      lastMessage: ChatModel.readString(raw['lastMessage']),
      lastMessageSenderId: ChatModel.readString(raw['lastMessageSenderId']),
      createdAtMillis: tsMillis,
      unreadCount: unread,
    );
  }

  factory ChatModel.fromUserChatsFallback({required String chatDocId, required String currentUid}) {
    final String? peer = ChatModel.peerFromChatDocId(chatDocId, currentUid);
    return ChatModel(chatId: chatDocId, otherUid: peer ?? '', otherDisplayName: peer ?? '', unreadCount: 0);
  }

  static String? peerFromChatDocId(String chatDocId, String currentUid) {
    final int sep = chatDocId.indexOf('_');
    if (sep < 0 || sep >= chatDocId.length - 1) {
      return null;
    }
    final String a = chatDocId.substring(0, sep);
    final String b = chatDocId.substring(sep + 1);
    if (a == currentUid) {
      return b;
    }
    if (b == currentUid) {
      return a;
    }
    return null;
  }

  static String? readString(Object? v) {
    if (v is String && v.trim().isNotEmpty) {
      return v.trim();
    }
    return null;
  }

  static int asInt(Object? v) {
    if (v is int) {
      return v;
    }
    if (v is num) {
      return v.round();
    }
    return 0;
  }

  static int? maybeMillis(Object? v) {
    if (v is int) {
      return v;
    }
    if (v is num) {
      return v.round();
    }
    return null;
  }

  final String chatId;
  final String otherUid;
  final String otherDisplayName;
  final String? otherPhotoUrl;
  final String? lastMessage;
  final String? lastMessageSenderId;
  final int? createdAtMillis;
  final int unreadCount;

  ChatEntity toEntity() => ChatEntity(
    chatId: chatId,
    otherUid: otherUid,
    otherDisplayName: otherDisplayName,
    otherPhotoUrl: otherPhotoUrl,
    lastMessage: lastMessage,
    lastMessageSenderId: lastMessageSenderId,
    lastMessageTimestamp: createdAtMillis != null ? DateTime.fromMillisecondsSinceEpoch(createdAtMillis!) : null,
    unreadCount: unreadCount,
  );
}
