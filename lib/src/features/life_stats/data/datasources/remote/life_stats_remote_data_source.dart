import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firebase/firestore_service.dart';
import '../../../../user_profile/data/datasources/remote/user_profile_remote_data_source.dart'
    show kLifeStatsDocId, kStatsCollection;
import '../../models/user_logged_life_stats_model.dart';

final class LifeStatsRemoteDataSource {
  const LifeStatsRemoteDataSource({required FirestoreService firestore}) : _firestore = firestore;

  final FirestoreService _firestore;

  DocumentReference<Map<String, Object?>> _lifeDoc(String uid) =>
      _firestore.instance.collection('users').doc(uid).collection(kStatsCollection).doc(kLifeStatsDocId);

  Future<UserLoggedLifeStatsModel?> fetch(String uid) async {
    final DocumentSnapshot<Map<String, Object?>> snap = await _lifeDoc(uid).get();
    if (!snap.exists || snap.data() == null) {
      return null;
    }
    return UserLoggedLifeStatsModel.fromJson(snap.data()!);
  }

  Future<void> patch(String uid, Map<String, Object?> data) async {
    await _lifeDoc(uid).set({...data, 'lastUpdated': FieldValue.serverTimestamp()}, SetOptions(merge: true));
  }
}
