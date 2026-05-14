import 'dart:io' show File, Platform;

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

part 'app_database.g.dart';

class WeekEntries extends Table {
  TextColumn get id => text()();

  IntColumn get year => integer()();

  IntColumn get weekNumber => integer()();

  TextColumn get mood => text()();

  TextColumn get note => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class MilestoneRows extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();

  TextColumn get description => text().nullable()();

  DateTimeColumn get date => dateTime()();

  TextColumn get category => text()();

  TextColumn get iconName => text()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [WeekEntries, MilestoneRows])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.deleteTable('milestone_rows');
        await m.createTable(milestoneRows);
      }
      if (from < 3) {
        await m.deleteTable('week_entries');
        await m.createTable(weekEntries);
      }
    },
  );
}

LazyDatabase _openConnection() => LazyDatabase(() async {
  if (Platform.isAndroid) {
    await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
  }
  final dir = await getApplicationDocumentsDirectory();
  final file = File(p.join(dir.path, 'life_in_numbers.sqlite'));
  return NativeDatabase.createInBackground(file);
});
