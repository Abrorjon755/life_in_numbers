import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firebase/firestore_service.dart';
import '../../life_calendar_ids.dart';

final class LifeCalendarRemoteDataSource {
  const LifeCalendarRemoteDataSource({required FirestoreService firestore}) : _firestore = firestore;

  final FirestoreService _firestore;

  CollectionReference<Map<String, Object?>> _collection(String uid) =>
      _firestore.instance.collection('users').doc(uid).collection('weekEntries');

  Future<List<Map<String, Object?>>> fetchAll(String uid) async {
    final QuerySnapshot<Map<String, Object?>> snap = await _collection(uid).get();
    return snap.docs.map((QueryDocumentSnapshot<Map<String, Object?>> d) {
      final Map<String, Object?> data = d.data();
      return <String, Object?>{'id': d.id, ...data};
    }).toList();
  }

  Future<void> upsert({
    required String uid,
    required int year,
    required int weekNumber,
    required String mood,
    required String? note,
  }) async {
    final String id = LifeCalendarIds.docId(year, weekNumber);
    await _collection(uid).doc(id).set(<String, Object?>{
      'year': year,
      'weekNumber': weekNumber,
      'mood': mood,
      'note': note,
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
