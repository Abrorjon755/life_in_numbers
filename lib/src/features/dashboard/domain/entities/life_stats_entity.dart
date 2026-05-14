import 'package:flutter/foundation.dart';

/// Life metrics derived from exact elapsed time since birth ([asOfMilliseconds]).
@immutable
final class LifeStatsEntity {
  const LifeStatsEntity({
    required this.asOfMilliseconds,
    required this.calendarYears,
    required this.calendarMonths,
    required this.totalYearsPrecise,
    required this.totalDaysPrecise,
    required this.totalWeeksPrecise,
    required this.totalHoursPrecise,
    required this.totalMinutesPrecise,
    required this.totalSecondsPrecise,
    required this.lifeProgressPercent,
    required this.estimatedSleepYears,
    required this.estimatedHeartbeatsPrecise,
    required this.estimatedBreathsPrecise,
  });

  /// Epoch ms used for this snapshot (for debugging / tests).
  final int asOfMilliseconds;

  final int calendarYears;
  final int calendarMonths;

  /// Fractional years since birth (365.25-day year).
  final double totalYearsPrecise;

  /// Continuous days since birth (not calendar-day floored).
  final double totalDaysPrecise;

  /// Continuous weeks (`totalDaysPrecise / 7`).
  final double totalWeeksPrecise;

  final double totalHoursPrecise;
  final double totalMinutesPrecise;
  final double totalSecondsPrecise;

  final double lifeProgressPercent;
  final double estimatedSleepYears;
  final double estimatedHeartbeatsPrecise;
  final double estimatedBreathsPrecise;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LifeStatsEntity &&
          asOfMilliseconds == other.asOfMilliseconds &&
          calendarYears == other.calendarYears &&
          calendarMonths == other.calendarMonths &&
          totalYearsPrecise == other.totalYearsPrecise &&
          totalDaysPrecise == other.totalDaysPrecise &&
          totalWeeksPrecise == other.totalWeeksPrecise &&
          totalHoursPrecise == other.totalHoursPrecise &&
          totalMinutesPrecise == other.totalMinutesPrecise &&
          totalSecondsPrecise == other.totalSecondsPrecise &&
          lifeProgressPercent == other.lifeProgressPercent &&
          estimatedSleepYears == other.estimatedSleepYears &&
          estimatedHeartbeatsPrecise == other.estimatedHeartbeatsPrecise &&
          estimatedBreathsPrecise == other.estimatedBreathsPrecise;

  @override
  int get hashCode => Object.hash(
    asOfMilliseconds,
    calendarYears,
    calendarMonths,
    totalYearsPrecise,
    totalDaysPrecise,
    totalWeeksPrecise,
    totalHoursPrecise,
    totalMinutesPrecise,
    totalSecondsPrecise,
    lifeProgressPercent,
    estimatedSleepYears,
    estimatedHeartbeatsPrecise,
    estimatedBreathsPrecise,
  );
}
