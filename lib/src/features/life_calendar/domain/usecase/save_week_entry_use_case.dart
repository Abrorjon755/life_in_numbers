import '../../../../core/error/error_handler.dart';
import '../entities/week_mood.dart';
import '../repository/life_calendar_repository.dart';

final class SaveWeekEntryUseCase {
  const SaveWeekEntryUseCase({required LifeCalendarRepository repository}) : _repository = repository;

  final LifeCalendarRepository _repository;

  Future<void> call({required int year, required int weekNumber, required WeekMood mood, required String? note}) =>
      handleVoidRequest(
        () => _repository.saveWeekEntry(year: year, weekNumber: weekNumber, mood: mood, note: note),
        name: 'SaveWeekEntryUseCase',
      );
}
