import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/storage/app_database.dart';
import '../../domain/entities/week_entry_entity.dart';
import '../../domain/entities/week_mood.dart';

final class WeekEntryModel {
  const WeekEntryModel({
    required this.id,
    required this.year,
    required this.weekNumber,
    required this.mood,
    required this.note,
    required this.createdAt,
  });

  final String id;
  final int year;
  final int weekNumber;
  final String mood;
  final String? note;
  final DateTime createdAt;

  factory WeekEntryModel.fromRow(WeekEntry row) => WeekEntryModel(
    id: row.id,
    year: row.year,
    weekNumber: row.weekNumber,
    mood: row.mood,
    note: row.note,
    createdAt: row.createdAt,
  );

  factory WeekEntryModel.fromFirestoreMap(Map<String, Object?> json) {
    final Object? createdRaw = json['createdAt'];
    return WeekEntryModel(
      id: (json['id'] as String?) ?? '',
      year: (json['year'] as int?) ?? 0,
      weekNumber: (json['weekNumber'] as int?) ?? 0,
      mood: (json['mood'] as String?) ?? '',
      note: json['note'] as String?,
      createdAt: _asDateTime(createdRaw),
    );
  }

  static DateTime _asDateTime(Object? value) {
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is DateTime) {
      return value;
    }
    return DateTime.now();
  }

  WeekEntryEntity toEntity() {
    final WeekMood? m = weekMoodFromStorage(mood);
    return WeekEntryEntity(id: id, year: year, weekNumber: weekNumber, mood: m ?? WeekMood.empty, note: note);
  }
}
