import '../../../../core/error/error_handler.dart';
import '../entities/milestone_entity.dart';
import '../repository/milestones_repository.dart';

final class GetMilestonesForUserUseCase {
  const GetMilestonesForUserUseCase({required MilestonesRepository repository}) : _repository = repository;

  final MilestonesRepository _repository;

  Future<List<MilestoneEntity>> call({required String userId}) =>
      handleRequest(() => _repository.getMilestonesForUser(userId), name: 'GetMilestonesForUserUseCase');
}
