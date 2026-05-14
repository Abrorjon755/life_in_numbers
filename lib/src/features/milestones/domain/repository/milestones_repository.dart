import '../entities/milestone_entity.dart';

abstract interface class MilestonesRepository {
  Future<List<MilestoneEntity>> getMilestones();

  /// Firestore-backed list only; does not mutate local cache for the signed-in user.
  Future<List<MilestoneEntity>> getMilestonesForUser(String uid);

  Future<void> addMilestone({
    required String title,
    required String? description,
    required DateTime date,
    required MilestoneCategory category,
    required String iconName,
  });

  Future<void> deleteMilestone(String id);
}
