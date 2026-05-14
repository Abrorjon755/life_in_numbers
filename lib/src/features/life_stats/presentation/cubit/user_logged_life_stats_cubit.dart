import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user_logged_life_stats_entity.dart';
import '../../domain/usecase/get_user_logged_life_stats_use_case.dart';
import 'user_logged_life_stats_cubit_state.dart';

enum LifeStatsCubitAction { none, load }

final class UserLoggedLifeStatsCubit extends Cubit<UserLoggedLifeStatsCubitState> {
  UserLoggedLifeStatsCubit({required GetUserLoggedLifeStatsUseCase getUserLoggedLifeStatsUseCase})
    : _getUserLoggedLifeStatsUseCase = getUserLoggedLifeStatsUseCase,
      super(const UserLoggedLifeStatsCubitState());

  final GetUserLoggedLifeStatsUseCase _getUserLoggedLifeStatsUseCase;

  Future<void> load({required String uid}) async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .load, errorMessage: null));
    try {
      final UserLoggedLifeStatsEntity? s = await _getUserLoggedLifeStatsUseCase(uid: uid);
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .success, action: .load, stats: s));
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .error, action: .load, errorMessage: e.toString()));
    }
  }
}
