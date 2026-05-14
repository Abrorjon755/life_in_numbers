import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firebase/firestore_service.dart';
import '../../models/privacy_settings_model.dart';
import '../../models/user_profile_model.dart';

const String kStatsCollection = 'stats';
const String kLifeStatsDocId = 'life';

final class UserProfileRemoteDataSource {
  const UserProfileRemoteDataSource({required FirestoreService firestore}) : _firestore = firestore;

  final FirestoreService _firestore;

  FirebaseFirestore get _db => _firestore.instance;

  Future<bool> userDocumentExists(String uid) async {
    final snap = await _db.collection('users').doc(uid).get();
    return snap.exists;
  }

  Future<UserProfileModel?> fetchProfile(String uid) async {
    final snap = await _db.collection('users').doc(uid).get();
    if (!snap.exists || snap.data() == null) {
      return null;
    }
    return UserProfileModel.fromFirestore(uid, snap.data()!);
  }

  Future<void> setProfile({
    required String uid,
    required String email,
    required String username,
    required String displayName,
    String? bio,
    required DateTime birthDate,
  }) async {
    final String lower = username.trim().toLowerCase();
    final DateTime now = .now();
    final PrivacySettingsModel privacy = .defaultModel();
    await _db.collection('users').doc(uid).set(<String, Object?>{
      'uid': uid,
      'email': email,
      'username': username.trim(),
      'usernameLower': lower,
      'displayName': displayName.trim(),
      'bio': bio?.trim(),
      'birthDate': Timestamp.fromDate(DateTime(birthDate.year, birthDate.month, birthDate.day)),
      'createdAt': Timestamp.fromDate(now),
      'privacy': privacy.toJson(),
    }, SetOptions(merge: true));
  }

  Future<void> updateProfileFields({
    required String uid,
    String? displayName,
    String? bio,
    String? photoUrl,
    DateTime? birthDate,
  }) async {
    final Map<String, Object?> data = <String, Object?>{};
    if (displayName != null) {
      data['displayName'] = displayName.trim();
    }
    if (bio != null) {
      data['bio'] = bio.trim();
    }
    if (photoUrl != null) {
      data['photoUrl'] = photoUrl;
    }
    if (birthDate != null) {
      data['birthDate'] = Timestamp.fromDate(DateTime(birthDate.year, birthDate.month, birthDate.day));
    }
    if (data.isEmpty) {
      return;
    }
    await _db.collection('users').doc(uid).update(data);
  }

  Future<void> updatePrivacy({
    required String uid,
    required bool showStats,
    required bool showHabits,
    required bool showMilestones,
  }) async {
    await _db.collection('users').doc(uid).update(<String, Object?>{
      'privacy': <String, Object?>{'showStats': showStats, 'showHabits': showHabits, 'showMilestones': showMilestones},
    });
  }

  Future<int> countUsernameLower(String usernameLower) async {
    final QuerySnapshot<Map<String, Object?>> snap = await _db
        .collection('users')
        .where('usernameLower', isEqualTo: usernameLower.trim().toLowerCase())
        .limit(1)
        .get();
    return snap.docs.length;
  }

  Future<void> setLifeStatsInitial(String uid) async {
    await _db.collection('users').doc(uid).collection(kStatsCollection).doc(kLifeStatsDocId).set(<String, Object?>{
      'totalDaysLived': 0,
      'totalHoursSlept': 0.0,
      'totalMusicListeningHours': 0.0,
      'totalWorkoutsCompleted': 0,
      'totalBooksRead': 0,
      'totalStepsWalked': 0,
      'totalScreenTimeHours': 0.0,
      'lastUpdated': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
