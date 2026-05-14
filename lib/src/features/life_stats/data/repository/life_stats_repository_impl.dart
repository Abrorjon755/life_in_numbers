import 'package:local_source/local_source.dart';

import '../../domain/entities/user_logged_life_stats_entity.dart';
import '../../domain/repository/life_stats_repository.dart';
import '../datasources/remote/life_stats_remote_data_source.dart';
import '../models/user_logged_life_stats_model.dart';

final class LifeStatsRepositoryImpl implements LifeStatsRepository {
  LifeStatsRepositoryImpl({required LifeStatsRemoteDataSource remote, required LocalSource localSource})
    : _remote = remote,
      _localSource = localSource;

  final LifeStatsRemoteDataSource _remote;
  final LocalSource _localSource;

  @override
  Future<UserLoggedLifeStatsEntity?> getStatsForUser(String uid) async {
    final UserLoggedLifeStatsModel? m = await _remote.fetch(uid);
    return m?.toEntity();
  }

  @override
  Future<void> updateStatsForCurrentUser({
    int? totalDaysLived,
    double? totalHoursSlept,
    double? totalMusicListeningHours,
    int? totalWorkoutsCompleted,
    int? totalBooksRead,
    int? totalStepsWalked,
    double? totalScreenTimeHours,
  }) async {
    if (!_localSource.isUserAuthenticated) {
      throw StateError('Not signed in');
    }
    final Map<String, Object?> data = <String, Object?>{};
    if (totalDaysLived != null) {
      data['totalDaysLived'] = totalDaysLived;
    }
    if (totalHoursSlept != null) {
      data['totalHoursSlept'] = totalHoursSlept;
    }
    if (totalMusicListeningHours != null) {
      data['totalMusicListeningHours'] = totalMusicListeningHours;
    }
    if (totalWorkoutsCompleted != null) {
      data['totalWorkoutsCompleted'] = totalWorkoutsCompleted;
    }
    if (totalBooksRead != null) {
      data['totalBooksRead'] = totalBooksRead;
    }
    if (totalStepsWalked != null) {
      data['totalStepsWalked'] = totalStepsWalked;
    }
    if (totalScreenTimeHours != null) {
      data['totalScreenTimeHours'] = totalScreenTimeHours;
    }
    if (data.isEmpty) {
      return;
    }
    await _remote.patch(_localSource.userID, data);
  }
}
