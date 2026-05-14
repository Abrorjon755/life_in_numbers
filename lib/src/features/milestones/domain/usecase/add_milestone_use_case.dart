import '../../../../core/error/error_handler.dart';
import '../entities/milestone_entity.dart';
import '../repository/milestones_repository.dart';

final class AddMilestoneUseCase {
  const AddMilestoneUseCase({required MilestonesRepository repository}) : _repository = repository;

  final MilestonesRepository _repository;

  Future<void> call({
    required String title,
    required String? description,
    required DateTime date,
    required MilestoneCategory category,
    required String iconName,
  }) => handleVoidRequest(
    () => _repository.addMilestone(
      title: title,
      description: description,
      date: date,
      category: category,
      iconName: iconName,
    ),
    name: 'AddMilestoneUseCase',
  );
}
