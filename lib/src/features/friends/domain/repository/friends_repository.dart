import '../entities/friend_entities.dart';

abstract interface class FriendsRepository {
  Future<List<FriendEntity>> getFriends(String uid);

  Future<List<FriendRequestEntity>> getIncomingRequests(String myUid);

  Future<List<FriendRequestEntity>> getOutgoingRequests(String myUid);

  Future<void> sendRequest({required String senderId, required String receiverId, required String senderDisplayName});

  Future<void> acceptRequest(String requestDocId);

  Future<void> rejectRequest(String requestDocId);

  Future<void> removeFriend({required String myUid, required String friendUid});

  Future<bool> isFriend({required String myUid, required String otherUid});

  Future<int> friendCount(String uid);
}
