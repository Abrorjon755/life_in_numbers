import '../../../../core/error/error_handler.dart';
import '../entities/milestone_entity.dart';
import '../repository/milestones_repository.dart';

final class GetMilestonesUseCase {
  const GetMilestonesUseCase({required MilestonesRepository repository}) : _repository = repository;

  final MilestonesRepository _repository;

  Future<List<MilestoneEntity>> call() =>
      handleRequest(() => _repository.getMilestones(), name: 'GetMilestonesUseCase');
}
