import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firebase/firestore_service.dart';

final class FriendsRemoteDataSource {
  const FriendsRemoteDataSource({required FirestoreService firestore}) : _firestore = firestore;

  final FirestoreService _firestore;

  CollectionReference<Map<String, Object?>> get _friendRequests => _firestore.instance.collection('friendRequests');

  CollectionReference<Map<String, Object?>> _friendsCol(String uid) =>
      _firestore.instance.collection('users').doc(uid).collection('friends');

  Future<List<Map<String, Object?>>> listFriends(String uid) async {
    final QuerySnapshot<Map<String, Object?>> snap = await _friendsCol(uid).get();
    return snap.docs
        .map((QueryDocumentSnapshot<Map<String, Object?>> d) => <String, Object?>{'friendUserId': d.id, ...d.data()})
        .toList();
  }

  Future<List<Map<String, Object?>>> pendingIncoming(String myUid) async {
    final QuerySnapshot<Map<String, Object?>> snap = await _friendRequests
        .where('receiverId', isEqualTo: myUid)
        .where('status', isEqualTo: 'pending')
        .get();
    return snap.docs
        .map((QueryDocumentSnapshot<Map<String, Object?>> d) => <String, Object?>{'requestId': d.id, ...d.data()})
        .toList();
  }

  Future<List<Map<String, Object?>>> pendingOutgoing(String myUid) async {
    final QuerySnapshot<Map<String, Object?>> snap = await _friendRequests
        .where('senderId', isEqualTo: myUid)
        .where('status', isEqualTo: 'pending')
        .get();
    return snap.docs
        .map((QueryDocumentSnapshot<Map<String, Object?>> d) => <String, Object?>{'requestId': d.id, ...d.data()})
        .toList();
  }

  Future<void> sendRequest({
    required String senderId,
    required String receiverId,
    required String senderDisplayName,
  }) async {
    await _friendRequests.add(<String, Object?>{
      'senderId': senderId,
      'receiverId': receiverId,
      'senderDisplayName': senderDisplayName.trim(),
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<Map<String, String>> resolveSenderLabels(Set<String> uids) async {
    if (uids.isEmpty) {
      return <String, String>{};
    }
    final Map<String, String> out = <String, String>{};
    await Future.wait(
      uids.map((String uid) async {
        final DocumentSnapshot<Map<String, Object?>> snap = await _firestore.instance
            .collection('users')
            .doc(uid)
            .get();
        final Map<String, Object?>? data = snap.data();
        if (data == null) {
          return;
        }
        final String displayName = ((data['displayName'] as String?) ?? '').trim();
        if (displayName.isNotEmpty) {
          out[uid] = displayName;
        }
      }),
    );
    return out;
  }

  Future<void> acceptRequest({required String requestDocId}) async {
    final DocumentSnapshot<Map<String, Object?>> doc = await _friendRequests.doc(requestDocId).get();
    final Map<String, Object?>? data = doc.data();
    if (data == null) {
      return;
    }
    final String? sender = data['senderId'] as String?;
    final String? receiver = data['receiverId'] as String?;
    if (sender == null || receiver == null) {
      return;
    }
    final WriteBatch batch = _firestore.instance.batch();
    final DateTime now = .now();
    batch.set(_friendsCol(sender).doc(receiver), <String, Object?>{
      'friendUserId': receiver,
      'createdAt': Timestamp.fromDate(now),
    });
    batch.set(_friendsCol(receiver).doc(sender), <String, Object?>{
      'friendUserId': sender,
      'createdAt': Timestamp.fromDate(now),
    });
    batch.delete(_friendRequests.doc(requestDocId));
    await batch.commit();
  }

  Future<void> rejectRequest(String requestDocId) async {
    await _friendRequests.doc(requestDocId).delete();
  }

  Future<void> removeFriend({required String myUid, required String friendUid}) async {
    final WriteBatch batch = _firestore.instance.batch();
    batch.delete(_friendsCol(myUid).doc(friendUid));
    batch.delete(_friendsCol(friendUid).doc(myUid));
    await batch.commit();
  }

  Future<bool> isFriend({required String myUid, required String otherUid}) async {
    final DocumentSnapshot<Map<String, Object?>> snap = await _friendsCol(myUid).doc(otherUid).get();
    return snap.exists;
  }

  Future<bool> hasPendingBetween({required String a, required String b}) async {
    final QuerySnapshot<Map<String, Object?>> one = await _friendRequests
        .where('senderId', isEqualTo: a)
        .where('receiverId', isEqualTo: b)
        .where('status', isEqualTo: 'pending')
        .limit(1)
        .get();
    if (one.docs.isNotEmpty) {
      return true;
    }
    final QuerySnapshot<Map<String, Object?>> two = await _friendRequests
        .where('senderId', isEqualTo: b)
        .where('receiverId', isEqualTo: a)
        .where('status', isEqualTo: 'pending')
        .limit(1)
        .get();
    return two.docs.isNotEmpty;
  }
}
