import 'package:drift/drift.dart';

import '../../../../../core/storage/app_database.dart';

final class MilestonesLocalDataSource {
  const MilestonesLocalDataSource({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  Future<void> replaceAll(List<MilestoneRow> rows) async {
    await _db.batch((Batch b) {
      b.deleteWhere(_db.milestoneRows, (_) => const Constant(true));
      for (final MilestoneRow r in rows) {
        b.insert(_db.milestoneRows, r, mode: .insertOrReplace);
      }
    });
  }

  Future<List<MilestoneRow>> fetchAll() =>
      (_db.select(_db.milestoneRows)..orderBy([(t) => OrderingTerm.desc(t.date)])).get();

  Future<void> insert(MilestoneRowsCompanion row) => _db.into(_db.milestoneRows).insert(row);

  Future<void> deleteById(String id) => (_db.delete(_db.milestoneRows)..where((t) => t.id.equals(id))).go();
}
