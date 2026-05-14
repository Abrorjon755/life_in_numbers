import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/friend_entities.dart';
import '../../domain/repository/friends_repository.dart';
import '../datasources/remote/friends_remote_data_source.dart';

final class FriendsRepositoryImpl implements FriendsRepository {
  const FriendsRepositoryImpl({required FriendsRemoteDataSource remote}) : _remote = remote;

  final FriendsRemoteDataSource _remote;

  @override
  Future<List<FriendEntity>> getFriends(String uid) async {
    final List<Map<String, Object?>> raw = await _remote.listFriends(uid);
    final List<FriendEntity> mapped = raw.map((Map<String, Object?> json) {
      final Object? c = json['createdAt'];
      return FriendEntity(friendUserId: (json['friendUserId'] as String?) ?? '', createdAt: _ts(c));
    }).toList();
    final Set<String> friendIds = mapped
        .map((FriendEntity f) => f.friendUserId)
        .where((String id) => id.isNotEmpty)
        .toSet();
    if (friendIds.isEmpty) {
      return mapped;
    }
    final Map<String, String> labels = await _remote.resolveSenderLabels(friendIds);
    return mapped
        .map(
          (FriendEntity f) =>
              FriendEntity(friendUserId: f.friendUserId, createdAt: f.createdAt, displayName: labels[f.friendUserId]),
        )
        .toList();
  }

  @override
  Future<List<FriendRequestEntity>> getIncomingRequests(String myUid) async {
    final List<Map<String, Object?>> raw = await _remote.pendingIncoming(myUid);
    final List<FriendRequestEntity> mapped = raw.map(_mapRequest).toList();
    final Set<String> missingLabels = mapped
        .where((FriendRequestEntity r) => _labelMissing(r.senderDisplayName))
        .map((FriendRequestEntity r) => r.senderId)
        .where((String id) => id.isNotEmpty)
        .toSet();
    if (missingLabels.isEmpty) {
      return mapped;
    }
    final Map<String, String> labels = await _remote.resolveSenderLabels(missingLabels);
    return mapped
        .map(
          (FriendRequestEntity r) => _labelMissing(r.senderDisplayName)
              ? FriendRequestEntity(
                  requestId: r.requestId,
                  senderId: r.senderId,
                  receiverId: r.receiverId,
                  createdAt: r.createdAt,
                  senderDisplayName: labels[r.senderId] ?? r.senderDisplayName,
                )
              : r,
        )
        .toList();
  }

  @override
  Future<List<FriendRequestEntity>> getOutgoingRequests(String myUid) async {
    final List<Map<String, Object?>> raw = await _remote.pendingOutgoing(myUid);
    return raw.map(_mapRequest).toList();
  }

  FriendRequestEntity _mapRequest(Map<String, Object?> json) {
    final Object? c = json['createdAt'];
    final String senderLabel = ((json['senderDisplayName'] as String?) ?? '').trim();
    return FriendRequestEntity(
      requestId: (json['requestId'] as String?) ?? '',
      senderId: (json['senderId'] as String?) ?? '',
      receiverId: (json['receiverId'] as String?) ?? '',
      createdAt: _ts(c),
      senderDisplayName: senderLabel.isEmpty ? null : senderLabel,
    );
  }

  static bool _labelMissing(String? value) => value == null || value.trim().isEmpty;

  static DateTime _ts(Object? v) {
    if (v is Timestamp) {
      return v.toDate();
    }
    if (v is DateTime) {
      return v;
    }
    return DateTime.now();
  }

  @override
  Future<void> sendRequest({required String senderId, required String receiverId, required String senderDisplayName}) =>
      _remote.sendRequest(senderId: senderId, receiverId: receiverId, senderDisplayName: senderDisplayName);

  @override
  Future<void> acceptRequest(String requestDocId) => _remote.acceptRequest(requestDocId: requestDocId);

  @override
  Future<void> rejectRequest(String requestDocId) => _remote.rejectRequest(requestDocId);

  @override
  Future<void> removeFriend({required String myUid, required String friendUid}) =>
      _remote.removeFriend(myUid: myUid, friendUid: friendUid);

  @override
  Future<bool> isFriend({required String myUid, required String otherUid}) =>
      _remote.isFriend(myUid: myUid, otherUid: otherUid);

  @override
  Future<int> friendCount(String uid) async {
    final List<FriendEntity> f = await getFriends(uid);
    return f.length;
  }
}
