import 'package:drift/drift.dart';

import '../../../../../core/storage/app_database.dart';
import '../../life_calendar_ids.dart';

final class LifeCalendarLocalDataSource {
  const LifeCalendarLocalDataSource({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  Future<List<WeekEntry>> fetchAll() => _db.select(_db.weekEntries).get();

  Future<void> replaceAll(List<WeekEntry> rows) async {
    await _db.batch((Batch b) {
      b.deleteWhere(_db.weekEntries, (_) => const Constant(true));
      for (final WeekEntry r in rows) {
        b.insert(_db.weekEntries, r, mode: .insertOrReplace);
      }
    });
  }

  Future<void> upsertWeek({
    required int year,
    required int weekNumber,
    required String mood,
    required String? note,
  }) async {
    final String id = LifeCalendarIds.docId(year, weekNumber);
    await (_db.delete(_db.weekEntries)..where((t) => t.id.equals(id))).go();
    await _db
        .into(_db.weekEntries)
        .insert(
          WeekEntriesCompanion.insert(
            id: id,
            year: year,
            weekNumber: weekNumber,
            mood: mood,
            note: Value(note),
            createdAt: .now(),
          ),
        );
  }
}
