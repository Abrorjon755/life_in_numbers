import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/domain/birth_date_repository.dart';
import '../../domain/usecase/get_week_entries_use_case.dart';
import '../../domain/usecase/save_week_entry_use_case.dart';
import '../../domain/entities/week_mood.dart';
import 'life_calendar_cubit_state.dart';

final class LifeCalendarCubit extends Cubit<LifeCalendarCubitState> {
  LifeCalendarCubit({
    required GetWeekEntriesUseCase getWeekEntriesUseCase,
    required SaveWeekEntryUseCase saveWeekEntryUseCase,
    required BirthDateRepository birthDateRepository,
  }) : _getWeekEntriesUseCase = getWeekEntriesUseCase,
       _saveWeekEntryUseCase = saveWeekEntryUseCase,
       _birthDateRepository = birthDateRepository,
       super(const LifeCalendarCubitState());

  final GetWeekEntriesUseCase _getWeekEntriesUseCase;
  final SaveWeekEntryUseCase _saveWeekEntryUseCase;
  final BirthDateRepository _birthDateRepository;

  Future<void> load() async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .load, errorMessage: null));
    try {
      final entries = await _getWeekEntriesUseCase();
      final DateTime? birth = _birthDateRepository.birthDate;
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .success, action: .load, entries: entries, birthDate: birth));
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .error, action: .load, errorMessage: e.toString()));
    }
  }

  Future<void> saveWeek({
    required int year,
    required int weekNumber,
    required WeekMood mood,
    required String? note,
  }) async {
    emit(state.copyWith(status: .loading, action: .save, errorMessage: null));
    try {
      await _saveWeekEntryUseCase(year: year, weekNumber: weekNumber, mood: mood, note: note);
      final entries = await _getWeekEntriesUseCase();
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .success, action: .save, entries: entries));
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(status: .error, action: .save, errorMessage: e.toString()));
    }
  }
}
