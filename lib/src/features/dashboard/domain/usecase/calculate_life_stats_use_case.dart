import '../../../../common/domain/birth_date_repository.dart';
import '../../../../core/error/error_handler.dart';

import '../entities/life_stats_entity.dart';
import '../error/dashboard_exceptions.dart';

final class CalculateLifeStatsUseCase {
  const CalculateLifeStatsUseCase({required BirthDateRepository birthDateRepository})
    : _birthDateRepository = birthDateRepository;

  final BirthDateRepository _birthDateRepository;

  static const int kDefaultLifespanYears = 80;
  static const double kSleepHoursPerDay = 8;
  static const double kHeartbeatsPerDay = 100000;
  static const double kBreathsPerDay = 23000;

  static const double kMsPerSecond = 1000;
  static const double kMsPerMinute = 60 * kMsPerSecond;
  static const double kMsPerHour = 60 * kMsPerMinute;
  static const double kMsPerDay = 24 * kMsPerHour;
  static const double kMsPerAvgYear = 365.25 * kMsPerDay;

  Future<LifeStatsEntity> call({DateTime? asOf, int expectedLifespanYears = kDefaultLifespanYears}) =>
      handleRequest(() async {
        final DateTime? birth = _birthDateRepository.birthDate;
        if (birth == null) {
          throw const MissingBirthDateException();
        }
        final DateTime now = asOf ?? .now();
        return _compute(birthDate: birth, asOf: now, expectedLifespanYears: expectedLifespanYears);
      }, name: 'CalculateLifeStatsUseCase');

  Future<LifeStatsEntity> callForBirthDate({
    required DateTime birthDate,
    DateTime? asOf,
    int expectedLifespanYears = kDefaultLifespanYears,
  }) => handleRequest(() async {
    final DateTime now = asOf ?? .now();
    return _compute(birthDate: birthDate, asOf: now, expectedLifespanYears: expectedLifespanYears);
  }, name: 'CalculateLifeStatsUseCase.callForBirthDate');

  LifeStatsEntity _compute({required DateTime birthDate, required DateTime asOf, required int expectedLifespanYears}) {
    final DateTime birthDay = DateTime(birthDate.year, birthDate.month, birthDate.day);
    final Duration lived = asOf.difference(birthDay);
    if (lived.isNegative) {
      throw const MissingBirthDateException();
    }

    final double ms = lived.inMilliseconds.toDouble();
    final double totalSecondsPrecise = ms / kMsPerSecond;
    final double totalMinutesPrecise = ms / kMsPerMinute;
    final double totalHoursPrecise = ms / kMsPerHour;
    final double totalDaysPrecise = ms / kMsPerDay;
    final double totalWeeksPrecise = totalDaysPrecise / 7;
    final double totalYearsPrecise = ms / kMsPerAvgYear;

    int calendarYears = asOf.year - birthDate.year;
    int calendarMonths = asOf.month - birthDate.month;
    final int dayDiff = asOf.day - birthDate.day;
    if (dayDiff < 0) {
      calendarMonths -= 1;
    }
    if (calendarMonths < 0) {
      calendarYears -= 1;
      calendarMonths += 12;
    }

    final DateTime expectedEnd = DateTime(birthDate.year + expectedLifespanYears, birthDate.month, birthDate.day);
    final double totalLifeMs = expectedEnd.difference(birthDay).inMilliseconds.toDouble();
    final double lifeProgressPercent = totalLifeMs <= 0 ? 100 : (ms / totalLifeMs * 100).clamp(0, 100);

    final double estimatedSleepYears = totalDaysPrecise * (kSleepHoursPerDay / 24) / 365.25;
    final double estimatedHeartbeatsPrecise = totalDaysPrecise * kHeartbeatsPerDay;
    final double estimatedBreathsPrecise = totalDaysPrecise * kBreathsPerDay;

    return LifeStatsEntity(
      asOfMilliseconds: asOf.millisecondsSinceEpoch,
      calendarYears: calendarYears,
      calendarMonths: calendarMonths,
      totalYearsPrecise: totalYearsPrecise,
      totalDaysPrecise: totalDaysPrecise,
      totalWeeksPrecise: totalWeeksPrecise,
      totalHoursPrecise: totalHoursPrecise,
      totalMinutesPrecise: totalMinutesPrecise,
      totalSecondsPrecise: totalSecondsPrecise,
      lifeProgressPercent: lifeProgressPercent,
      estimatedSleepYears: estimatedSleepYears,
      estimatedHeartbeatsPrecise: estimatedHeartbeatsPrecise,
      estimatedBreathsPrecise: estimatedBreathsPrecise,
    );
  }
}
