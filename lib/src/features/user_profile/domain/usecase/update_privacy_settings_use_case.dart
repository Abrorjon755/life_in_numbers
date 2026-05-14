import '../../../../core/error/error_handler.dart';
import '../repository/user_profile_repository.dart';

final class UpdatePrivacySettingsUseCase {
  const UpdatePrivacySettingsUseCase({required UserProfileRepository repository}) : _repository = repository;

  final UserProfileRepository _repository;

  Future<void> call({
    required String uid,
    required bool showStats,
    required bool showHabits,
    required bool showMilestones,
  }) => handleVoidRequest(
    () => _repository.updatePrivacy(
      uid: uid,
      showStats: showStats,
      showHabits: showHabits,
      showMilestones: showMilestones,
    ),
    name: 'UpdatePrivacySettingsUseCase',
  );
}
