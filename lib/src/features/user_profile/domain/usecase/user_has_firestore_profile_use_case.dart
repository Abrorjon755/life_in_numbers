import '../../../../core/error/error_handler.dart';
import '../repository/user_profile_repository.dart';

final class UserHasFirestoreProfileUseCase {
  const UserHasFirestoreProfileUseCase({required UserProfileRepository repository}) : _repository = repository;

  final UserProfileRepository _repository;

  Future<bool> call({required String uid}) =>
      handleRequest(() => _repository.profileExists(uid: uid), name: 'UserHasFirestoreProfileUseCase');
}
