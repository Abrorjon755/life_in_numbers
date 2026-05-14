import 'package:flutter/foundation.dart';

@immutable
final class ChatEntity {
  const ChatEntity({
    required this.chatId,
    required this.otherUid,
    required this.otherDisplayName,
    this.otherPhotoUrl,
    this.lastMessage,
    this.lastMessageSenderId,
    this.lastMessageTimestamp,
    this.unreadCount = 0,
  });

  final String chatId;
  final String otherUid;
  final String otherDisplayName;
  final String? otherPhotoUrl;
  final String? lastMessage;
  final String? lastMessageSenderId;
  final DateTime? lastMessageTimestamp;
  final int unreadCount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatEntity &&
          chatId == other.chatId &&
          otherUid == other.otherUid &&
          otherDisplayName == other.otherDisplayName &&
          otherPhotoUrl == other.otherPhotoUrl &&
          lastMessage == other.lastMessage &&
          lastMessageSenderId == other.lastMessageSenderId &&
          lastMessageTimestamp == other.lastMessageTimestamp &&
          unreadCount == other.unreadCount;

  @override
  int get hashCode => Object.hash(
    chatId,
    otherUid,
    otherDisplayName,
    otherPhotoUrl,
    lastMessage,
    lastMessageSenderId,
    lastMessageTimestamp,
    unreadCount,
  );
}
