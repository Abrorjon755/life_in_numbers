import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/domain/birth_date_repository.dart';
import '../../domain/error/dashboard_exceptions.dart';
import '../../domain/usecase/calculate_life_stats_use_case.dart';
import 'dashboard_cubit_state.dart';

final class DashboardCubit extends Cubit<DashboardCubitState> {
  DashboardCubit({
    required CalculateLifeStatsUseCase calculateLifeStatsUseCase,
    required BirthDateRepository birthDateRepository,
  }) : _calculateLifeStatsUseCase = calculateLifeStatsUseCase,
       _birthDateRepository = birthDateRepository,
       super(const DashboardCubitState()) {
    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) => _tick());
  }

  final CalculateLifeStatsUseCase _calculateLifeStatsUseCase;
  final BirthDateRepository _birthDateRepository;
  Timer? _timer;

  Future<void> load() async {
    if (state.status.isLoading) return;
    if (_birthDateRepository.birthDate == null) {
      emit(
        DashboardCubitState(
          status: .error,
          action: .refresh,
          errorMessage: const MissingBirthDateException().toString(),
        ),
      );
      return;
    }
    emit(state.copyWith(status: .loading, action: .refresh, errorMessage: null));
    try {
      final stats = await _calculateLifeStatsUseCase();
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .success, action: .refresh, stats: stats));
    } on MissingBirthDateException catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .error, action: .refresh, errorMessage: e.toString()));
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .error, action: .refresh, errorMessage: e.toString()));
    }
  }

  Future<void> _tick() async {
    if (_birthDateRepository.birthDate == null) {
      return;
    }
    if (state.status.isError) return;
    if (state.stats == null && (state.status.isInitial || state.status.isLoading)) return;
    try {
      final stats = await _calculateLifeStatsUseCase();
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .success, stats: stats));
    } on MissingBirthDateException {
      // onboarding flow expected to prevent this
    } catch (_) {
      // keep previous stats on transient errors
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
