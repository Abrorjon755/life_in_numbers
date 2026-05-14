import '../../../../core/error/error_handler.dart';
import '../repository/life_stats_repository.dart';

final class UpdateUserLoggedLifeStatsUseCase {
  const UpdateUserLoggedLifeStatsUseCase({required LifeStatsRepository repository}) : _repository = repository;

  final LifeStatsRepository _repository;

  Future<void> call({
    int? totalDaysLived,
    double? totalHoursSlept,
    double? totalMusicListeningHours,
    int? totalWorkoutsCompleted,
    int? totalBooksRead,
    int? totalStepsWalked,
    double? totalScreenTimeHours,
  }) => handleVoidRequest(
    () => _repository.updateStatsForCurrentUser(
      totalDaysLived: totalDaysLived,
      totalHoursSlept: totalHoursSlept,
      totalMusicListeningHours: totalMusicListeningHours,
      totalWorkoutsCompleted: totalWorkoutsCompleted,
      totalBooksRead: totalBooksRead,
      totalStepsWalked: totalStepsWalked,
      totalScreenTimeHours: totalScreenTimeHours,
    ),
    name: 'UpdateUserLoggedLifeStatsUseCase',
  );
}
