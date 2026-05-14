import '../../../../core/error/error_handler.dart';
import '../repository/milestones_repository.dart';

final class DeleteMilestoneUseCase {
  const DeleteMilestoneUseCase({required MilestonesRepository repository}) : _repository = repository;

  final MilestonesRepository _repository;

  Future<void> call({required String id}) =>
      handleVoidRequest(() => _repository.deleteMilestone(id), name: 'DeleteMilestoneUseCase');
}
