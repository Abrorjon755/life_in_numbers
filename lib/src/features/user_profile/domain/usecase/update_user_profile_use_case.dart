import '../../../../core/error/error_handler.dart';
import '../repository/user_profile_repository.dart';

final class UpdateUserProfileUseCase {
  const UpdateUserProfileUseCase({required UserProfileRepository repository}) : _repository = repository;

  final UserProfileRepository _repository;

  Future<void> call({required String uid, String? displayName, String? bio, String? photoUrl, DateTime? birthDate}) =>
      handleVoidRequest(
        () => _repository.updateProfile(
          uid: uid,
          displayName: displayName,
          bio: bio,
          photoUrl: photoUrl,
          birthDate: birthDate,
        ),
        name: 'UpdateUserProfileUseCase',
      );
}
