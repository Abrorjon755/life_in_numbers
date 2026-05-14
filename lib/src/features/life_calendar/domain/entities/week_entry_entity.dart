import 'package:flutter/foundation.dart';

import 'week_mood.dart';

@immutable
final class WeekEntryEntity {
  const WeekEntryEntity({
    required this.id,
    required this.year,
    required this.weekNumber,
    required this.mood,
    required this.note,
  });

  final String id;
  final int year;
  final int weekNumber;
  final WeekMood mood;
  final String? note;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeekEntryEntity &&
          id == other.id &&
          year == other.year &&
          weekNumber == other.weekNumber &&
          mood == other.mood &&
          note == other.note;

  @override
  int get hashCode => Object.hash(id, year, weekNumber, mood, note);
}
