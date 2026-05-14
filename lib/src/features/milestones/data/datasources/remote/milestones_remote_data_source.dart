import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firebase/firestore_service.dart';
import '../../../domain/entities/milestone_entity.dart';

final class MilestonesRemoteDataSource {
  const MilestonesRemoteDataSource({required FirestoreService firestore}) : _firestore = firestore;

  final FirestoreService _firestore;

  CollectionReference<Map<String, Object?>> _collection(String uid) =>
      _firestore.instance.collection('users').doc(uid).collection('milestones');

  Future<List<Map<String, Object?>>> fetchAll(String uid) async {
    final QuerySnapshot<Map<String, Object?>> snap = await _collection(uid).orderBy('date', descending: true).get();
    return snap.docs.map((QueryDocumentSnapshot<Map<String, Object?>> d) {
      final Map<String, Object?> data = d.data();
      return <String, Object?>{'id': d.id, ...data};
    }).toList();
  }

  Future<String> add({
    required String uid,
    required String title,
    required String? description,
    required DateTime date,
    required MilestoneCategory category,
    required String iconName,
  }) async {
    final DocumentReference<Map<String, Object?>> ref = _collection(uid).doc();
    await ref.set(<String, Object?>{
      'title': title,
      'description': description,
      'date': Timestamp.fromDate(date),
      'category': category.name,
      'iconName': iconName,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return ref.id;
  }

  Future<void> delete({required String uid, required String milestoneId}) async {
    await _collection(uid).doc(milestoneId).delete();
  }
}
