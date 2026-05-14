import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firebase/firestore_service.dart';

final class SearchRemoteDataSource {
  const SearchRemoteDataSource({required FirestoreService firestore}) : _firestore = firestore;

  final FirestoreService _firestore;

  Future<List<Map<String, Object?>>> searchByUsernamePrefix(String prefixRaw) async {
    final String p = prefixRaw.trim().toLowerCase();
    if (p.isEmpty) {
      return <Map<String, Object?>>[];
    }
    final String end = '$p\uf8ff';
    final QuerySnapshot<Map<String, Object?>> snap = await _firestore.instance
        .collection('users')
        .where('usernameLower', isGreaterThanOrEqualTo: p)
        .where('usernameLower', isLessThan: end)
        .limit(25)
        .get();
    return snap.docs.map((QueryDocumentSnapshot<Map<String, Object?>> d) {
      final Map<String, Object?> data = d.data();
      return <String, Object?>{'uid': d.id, ...data};
    }).toList();
  }
}
