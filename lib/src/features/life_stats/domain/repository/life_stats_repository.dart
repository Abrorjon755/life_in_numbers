import '../entities/user_logged_life_stats_entity.dart';

abstract interface class LifeStatsRepository {
  Future<UserLoggedLifeStatsEntity?> getStatsForUser(String uid);

  Future<void> updateStatsForCurrentUser({
    int? totalDaysLived,
    double? totalHoursSlept,
    double? totalMusicListeningHours,
    int? totalWorkoutsCompleted,
    int? totalBooksRead,
    int? totalStepsWalked,
    double? totalScreenTimeHours,
  });
}
