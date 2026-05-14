import 'package:drift/drift.dart';
import 'package:local_source/local_source.dart';

import '../../../../core/storage/app_database.dart';
import '../../domain/entities/milestone_entity.dart';
import '../../domain/repository/milestones_repository.dart';
import '../datasources/local/milestones_local_data_source.dart';
import '../datasources/remote/milestones_remote_data_source.dart';
import '../models/milestone_model.dart';

final class MilestonesRepositoryImpl implements MilestonesRepository {
  MilestonesRepositoryImpl({
    required MilestonesLocalDataSource localDataSource,
    required MilestonesRemoteDataSource remoteDataSource,
    required LocalSource localSource,
  }) : _local = localDataSource,
       _remote = remoteDataSource,
       _localSource = localSource;

  final MilestonesLocalDataSource _local;
  final MilestonesRemoteDataSource _remote;
  final LocalSource _localSource;

  @override
  Future<List<MilestoneEntity>> getMilestonesForUser(String uid) async {
    final List<Map<String, Object?>> remote = await _remote.fetchAll(uid);
    return remote.map((Map<String, Object?> json) => MilestoneModel.fromFirestoreMap(json).toEntity()).toList();
  }

  @override
  Future<List<MilestoneEntity>> getMilestones() async {
    if (_localSource.isUserAuthenticated) {
      try {
        final List<Map<String, Object?>> remote = await _remote.fetchAll(_localSource.userID);
        final List<MilestoneRow> rows = remote.map((Map<String, Object?> json) {
          final MilestoneModel m = MilestoneModel.fromFirestoreMap(json);
          return MilestoneRow(
            id: m.id,
            title: m.title,
            description: m.description,
            date: m.date,
            category: m.category,
            iconName: m.iconName,
            createdAt: m.createdAt,
          );
        }).toList();
        await _local.replaceAll(rows);
      } catch (_) {
        // offline: use cache
      }
    }
    final List<MilestoneRow> rows = await _local.fetchAll();
    return rows.map((MilestoneRow r) => MilestoneModel.fromRow(r).toEntity()).toList();
  }

  @override
  Future<void> addMilestone({
    required String title,
    required String? description,
    required DateTime date,
    required MilestoneCategory category,
    required String iconName,
  }) async {
    if (!_localSource.isUserAuthenticated) {
      throw StateError('Not signed in');
    }
    final String uid = _localSource.userID;
    final String id = await _remote.add(
      uid: uid,
      title: title,
      description: description,
      date: date,
      category: category,
      iconName: iconName,
    );
    await _local.insert(
      .insert(
        id: id,
        title: title,
        description: description != null ? Value(description) : const Value.absent(),
        date: date,
        category: category.name,
        iconName: iconName,
        createdAt: .now(),
      ),
    );
  }

  @override
  Future<void> deleteMilestone(String id) async {
    if (_localSource.isUserAuthenticated) {
      await _remote.delete(uid: _localSource.userID, milestoneId: id);
    }
    await _local.deleteById(id);
  }
}
