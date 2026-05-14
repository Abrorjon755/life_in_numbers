import '../../../../common/domain/usecase/persist_birth_date_use_case.dart';

import 'get_user_profile_use_case.dart';

/// Copies `birthDate` from the remote user profile into local storage (for dashboard / calendar).
final class HydrateLocalBirthDateUseCase {
  const HydrateLocalBirthDateUseCase({
    required GetUserProfileUseCase getUserProfileUseCase,
    required PersistBirthDateUseCase persistBirthDateUseCase,
  }) : _getUserProfileUseCase = getUserProfileUseCase,
       _persistBirthDateUseCase = persistBirthDateUseCase;

  final GetUserProfileUseCase _getUserProfileUseCase;
  final PersistBirthDateUseCase _persistBirthDateUseCase;

  Future<void> call({required String uid}) async {
    final profile = await _getUserProfileUseCase(uid: uid);
    if (profile != null) {
      await _persistBirthDateUseCase(profile.birthDate);
    }
  }
}
