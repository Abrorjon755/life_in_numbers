import '../entities/week_entry_entity.dart';
import '../entities/week_mood.dart';

abstract interface class LifeCalendarRepository {
  Future<List<WeekEntryEntity>> getWeekEntries();

  Future<void> saveWeekEntry({
    required int year,
    required int weekNumber,
    required WeekMood mood,
    required String? note,
  });
}
