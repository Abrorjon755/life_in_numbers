import '../../../../core/error/error_handler.dart';
import '../repository/user_profile_repository.dart';

final class CheckUsernameAvailableUseCase {
  const CheckUsernameAvailableUseCase({required UserProfileRepository repository}) : _repository = repository;

  final UserProfileRepository _repository;

  Future<bool> call({required String username}) {
    final String lower = username.trim().toLowerCase();
    return handleRequest(() => _repository.isUsernameAvailable(lower), name: 'CheckUsernameAvailableUseCase');
  }
}
