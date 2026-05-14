import '../../../../core/error/error_handler.dart';
import '../repository/user_profile_repository.dart';

final class InitializeUserLifeStatsUseCase {
  const InitializeUserLifeStatsUseCase({required UserProfileRepository repository}) : _repository = repository;

  final UserProfileRepository _repository;

  Future<void> call({required String uid}) => handleVoidRequest(
    () => _repository.initializeLifeStatsDocument(uid: uid),
    name: 'InitializeUserLifeStatsUseCase',
  );
}
