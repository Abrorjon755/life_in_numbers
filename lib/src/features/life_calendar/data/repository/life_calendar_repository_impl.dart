import 'package:local_source/local_source.dart';

import '../../../../core/storage/app_database.dart';
import '../../domain/entities/week_entry_entity.dart';
import '../../domain/entities/week_mood.dart';
import '../../domain/repository/life_calendar_repository.dart';
import '../datasources/local/life_calendar_local_data_source.dart';
import '../datasources/remote/life_calendar_remote_data_source.dart';
import '../models/week_entry_model.dart';

final class LifeCalendarRepositoryImpl implements LifeCalendarRepository {
  LifeCalendarRepositoryImpl({
    required LifeCalendarLocalDataSource localDataSource,
    required LifeCalendarRemoteDataSource remoteDataSource,
    required LocalSource localSource,
  }) : _local = localDataSource,
       _remote = remoteDataSource,
       _localSource = localSource;

  final LifeCalendarLocalDataSource _local;
  final LifeCalendarRemoteDataSource _remote;
  final LocalSource _localSource;

  @override
  Future<List<WeekEntryEntity>> getWeekEntries() async {
    if (_localSource.isUserAuthenticated) {
      try {
        final List<Map<String, Object?>> remote = await _remote.fetchAll(_localSource.userID);
        final List<WeekEntry> rows = remote.map((Map<String, Object?> json) {
          final WeekEntryModel m = WeekEntryModel.fromFirestoreMap(json);
          return WeekEntry(
            id: m.id,
            year: m.year,
            weekNumber: m.weekNumber,
            mood: m.mood,
            note: m.note,
            createdAt: m.createdAt,
          );
        }).toList();
        await _local.replaceAll(rows);
      } catch (_) {
        // offline
      }
    }
    final List<WeekEntry> rows = await _local.fetchAll();
    return rows.map((WeekEntry r) => WeekEntryModel.fromRow(r).toEntity()).toList();
  }

  @override
  Future<void> saveWeekEntry({
    required int year,
    required int weekNumber,
    required WeekMood mood,
    required String? note,
  }) async {
    if (_localSource.isUserAuthenticated) {
      try {
        await _remote.upsert(
          uid: _localSource.userID,
          year: year,
          weekNumber: weekNumber,
          mood: mood.storageKey,
          note: note,
        );
      } catch (_) {
        // still persist locally
      }
    }
    await _local.upsertWeek(year: year, weekNumber: weekNumber, mood: mood.storageKey, note: note);
  }
}
