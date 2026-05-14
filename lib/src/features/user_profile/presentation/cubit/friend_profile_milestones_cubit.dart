import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../milestones/domain/usecase/get_milestones_for_user_use_case.dart';
import 'friend_profile_milestones_cubit_state.dart';

final class FriendProfileMilestonesCubit extends Cubit<FriendProfileMilestonesState> {
  FriendProfileMilestonesCubit({required GetMilestonesForUserUseCase getMilestonesForUserUseCase})
    : _getMilestonesForUserUseCase = getMilestonesForUserUseCase,
      super(const FriendProfileMilestonesState());

  final GetMilestonesForUserUseCase _getMilestonesForUserUseCase;

  Future<void> load({required String userId}) async {
    if (state.status.isLoading) {
      return;
    }
    emit(state.copyWith(status: .loading, errorMessage: null));
    try {
      final items = await _getMilestonesForUserUseCase(userId: userId);
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .success, items: items));
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .error, errorMessage: e.toString()));
    }
  }
}
