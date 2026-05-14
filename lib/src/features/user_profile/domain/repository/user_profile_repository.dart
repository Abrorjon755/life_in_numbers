import '../entities/user_profile_entity.dart';

abstract interface class UserProfileRepository {
  Future<bool> profileExists({required String uid});

  Future<UserProfileEntity?> getProfile({required String uid});

  Future<void> createProfile({
    required String uid,
    required String email,
    required String username,
    required String displayName,
    String? bio,
    required DateTime birthDate,
  });

  Future<void> updateProfile({
    required String uid,
    String? displayName,
    String? bio,
    String? photoUrl,
    DateTime? birthDate,
  });

  Future<void> updatePrivacy({
    required String uid,
    required bool showStats,
    required bool showHabits,
    required bool showMilestones,
  });

  /// Returns true if no other user has this lowercase username.
  Future<bool> isUsernameAvailable(String usernameLower);

  /// Ensures default life stats document exists at `users/{uid}/stats/life`.
  Future<void> initializeLifeStatsDocument({required String uid});
}
