import '../../../../core/error/error_handler.dart';
import '../repository/user_profile_repository.dart';

final class CreateUserProfileUseCase {
  const CreateUserProfileUseCase({required UserProfileRepository repository}) : _repository = repository;

  final UserProfileRepository _repository;

  Future<void> call({
    required String uid,
    required String email,
    required String username,
    required String displayName,
    String? bio,
    required DateTime birthDate,
  }) => handleVoidRequest(
    () => _repository.createProfile(
      uid: uid,
      email: email,
      username: username,
      displayName: displayName,
      bio: bio,
      birthDate: birthDate,
    ),
    name: 'CreateUserProfileUseCase',
  );
}
