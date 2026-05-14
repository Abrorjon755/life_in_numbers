import 'package:flutter/foundation.dart';

@immutable
final class MessageEntity {
  const MessageEntity({
    required this.messageId,
    required this.senderId,
    required this.receiverId,
    required this.text,
    required this.createdAt,
    required this.seen,
  });

  final String messageId;
  final String senderId;
  final String receiverId;
  final String text;
  final DateTime createdAt;
  final bool seen;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MessageEntity &&
          messageId == other.messageId &&
          senderId == other.senderId &&
          receiverId == other.receiverId &&
          text == other.text &&
          createdAt == other.createdAt &&
          seen == other.seen;

  @override
  int get hashCode => Object.hash(messageId, senderId, receiverId, text, createdAt, seen);
}
