import '../../../../core/error/error_handler.dart';
import '../entities/user_profile_entity.dart';
import '../repository/user_profile_repository.dart';

final class GetUserProfileUseCase {
  const GetUserProfileUseCase({required UserProfileRepository repository}) : _repository = repository;

  final UserProfileRepository _repository;

  Future<UserProfileEntity?> call({required String uid}) =>
      handleRequest(() => _repository.getProfile(uid: uid), name: 'GetUserProfileUseCase');
}
