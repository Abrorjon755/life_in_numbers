import '../../../../core/error/error_handler.dart';
import '../entities/week_entry_entity.dart';
import '../repository/life_calendar_repository.dart';

final class GetWeekEntriesUseCase {
  const GetWeekEntriesUseCase({required LifeCalendarRepository repository}) : _repository = repository;

  final LifeCalendarRepository _repository;

  Future<List<WeekEntryEntity>> call() =>
      handleRequest(() => _repository.getWeekEntries(), name: 'GetWeekEntriesUseCase');
}
