import 'package:flutter/foundation.dart';

@immutable
final class FriendEntity {
  const FriendEntity({required this.friendUserId, required this.createdAt, this.displayName});

  final String friendUserId;
  final DateTime createdAt;
  final String? displayName;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FriendEntity &&
          friendUserId == other.friendUserId &&
          createdAt == other.createdAt &&
          displayName == other.displayName;

  @override
  int get hashCode => Object.hash(friendUserId, createdAt, displayName);
}

@immutable
final class FriendRequestEntity {
  const FriendRequestEntity({
    required this.requestId,
    required this.senderId,
    required this.receiverId,
    required this.createdAt,
    this.senderDisplayName,
  });

  final String requestId;
  final String senderId;
  final String receiverId;
  final DateTime createdAt;
  final String? senderDisplayName;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FriendRequestEntity &&
          requestId == other.requestId &&
          senderId == other.senderId &&
          receiverId == other.receiverId &&
          createdAt == other.createdAt &&
          senderDisplayName == other.senderDisplayName;

  @override
  int get hashCode => Object.hash(requestId, senderId, receiverId, createdAt, senderDisplayName);
}
