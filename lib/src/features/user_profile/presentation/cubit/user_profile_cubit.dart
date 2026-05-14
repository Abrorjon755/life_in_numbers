import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/domain/usecase/persist_birth_date_use_case.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/usecase/get_user_profile_use_case.dart';
import '../../domain/usecase/update_privacy_settings_use_case.dart';
import '../../domain/usecase/update_user_profile_use_case.dart';
import 'user_profile_cubit_state.dart';

enum UserProfileAction { none, load, update }

final class UserProfileCubit extends Cubit<UserProfileCubitState> {
  UserProfileCubit({
    required GetUserProfileUseCase getUserProfileUseCase,
    required UpdateUserProfileUseCase updateUserProfileUseCase,
    required UpdatePrivacySettingsUseCase updatePrivacySettingsUseCase,
    required PersistBirthDateUseCase persistBirthDateUseCase,
  }) : _getUserProfileUseCase = getUserProfileUseCase,
       _updateUserProfileUseCase = updateUserProfileUseCase,
       _updatePrivacySettingsUseCase = updatePrivacySettingsUseCase,
       _persistBirthDateUseCase = persistBirthDateUseCase,
       super(const UserProfileCubitState());

  final GetUserProfileUseCase _getUserProfileUseCase;
  final UpdateUserProfileUseCase _updateUserProfileUseCase;
  final UpdatePrivacySettingsUseCase _updatePrivacySettingsUseCase;
  final PersistBirthDateUseCase _persistBirthDateUseCase;

  Future<void> _persistBirthFromProfile(UserProfileEntity? profile) async {
    if (profile != null) {
      await _persistBirthDateUseCase(profile.birthDate);
    }
  }

  Future<void> load({required String uid}) async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .load, errorMessage: null));
    try {
      final UserProfileEntity? p = await _getUserProfileUseCase(uid: uid);
      await _persistBirthFromProfile(p);
      emit(state.copyWith(status: .success, action: .load, profile: p));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .load, errorMessage: e.toString()));
    }
  }

  Future<void> updateProfile({
    required String uid,
    String? displayName,
    String? bio,
    String? photoUrl,
    DateTime? birthDate,
  }) async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .update, errorMessage: null));
    try {
      await _updateUserProfileUseCase(
        uid: uid,
        displayName: displayName,
        bio: bio,
        photoUrl: photoUrl,
        birthDate: birthDate,
      );
      final UserProfileEntity? p = await _getUserProfileUseCase(uid: uid);
      await _persistBirthFromProfile(p);
      emit(state.copyWith(status: .success, action: .update, profile: p));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .update, errorMessage: e.toString()));
    }
  }

  Future<void> updatePrivacy({
    required String uid,
    required bool showStats,
    required bool showHabits,
    required bool showMilestones,
  }) async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .update, errorMessage: null));
    try {
      await _updatePrivacySettingsUseCase(
        uid: uid,
        showStats: showStats,
        showHabits: showHabits,
        showMilestones: showMilestones,
      );
      final UserProfileEntity? p = await _getUserProfileUseCase(uid: uid);
      await _persistBirthFromProfile(p);
      emit(state.copyWith(status: .success, action: .update, profile: p));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .update, errorMessage: e.toString()));
    }
  }
}
