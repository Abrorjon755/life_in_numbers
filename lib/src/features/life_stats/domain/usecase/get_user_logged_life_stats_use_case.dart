import '../../../../core/error/error_handler.dart';
import '../entities/user_logged_life_stats_entity.dart';
import '../repository/life_stats_repository.dart';

final class GetUserLoggedLifeStatsUseCase {
  const GetUserLoggedLifeStatsUseCase({required LifeStatsRepository repository}) : _repository = repository;

  final LifeStatsRepository _repository;

  Future<UserLoggedLifeStatsEntity?> call({required String uid}) =>
      handleRequest(() => _repository.getStatsForUser(uid), name: 'GetUserLoggedLifeStatsUseCase');
}
