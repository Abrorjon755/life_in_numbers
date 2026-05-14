import '../../domain/entities/user_profile_entity.dart';
import '../../domain/error/user_profile_exceptions.dart';
import '../../domain/repository/user_profile_repository.dart';
import '../datasources/remote/user_profile_remote_data_source.dart';

final class UserProfileRepositoryImpl implements UserProfileRepository {
  const UserProfileRepositoryImpl({required UserProfileRemoteDataSource remote}) : _remote = remote;

  final UserProfileRemoteDataSource _remote;

  @override
  Future<bool> profileExists({required String uid}) => _remote.userDocumentExists(uid);

  @override
  Future<UserProfileEntity?> getProfile({required String uid}) async {
    final model = await _remote.fetchProfile(uid);
    return model?.toEntity();
  }

  @override
  Future<void> createProfile({
    required String uid,
    required String email,
    required String username,
    required String displayName,
    String? bio,
    required DateTime birthDate,
  }) async {
    final String lower = username.trim().toLowerCase();
    final int taken = await _remote.countUsernameLower(lower);
    if (taken > 0) {
      throw const UsernameAlreadyTakenException();
    }
    await _remote.setProfile(
      uid: uid,
      email: email,
      username: username,
      displayName: displayName,
      bio: bio,
      birthDate: birthDate,
    );
  }

  @override
  Future<void> updateProfile({
    required String uid,
    String? displayName,
    String? bio,
    String? photoUrl,
    DateTime? birthDate,
  }) => _remote.updateProfileFields(
    uid: uid,
    displayName: displayName,
    bio: bio,
    photoUrl: photoUrl,
    birthDate: birthDate,
  );

  @override
  Future<void> updatePrivacy({
    required String uid,
    required bool showStats,
    required bool showHabits,
    required bool showMilestones,
  }) => _remote.updatePrivacy(uid: uid, showStats: showStats, showHabits: showHabits, showMilestones: showMilestones);

  @override
  Future<bool> isUsernameAvailable(String usernameLower) async {
    final int n = await _remote.countUsernameLower(usernameLower);
    return n == 0;
  }

  @override
  Future<void> initializeLifeStatsDocument({required String uid}) => _remote.setLifeStatsInitial(uid);
}
