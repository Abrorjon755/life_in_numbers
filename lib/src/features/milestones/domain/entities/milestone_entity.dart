import 'package:flutter/foundation.dart';

enum MilestoneCategory { education, career, relationship, travel, health, personal, other }

@immutable
final class MilestoneEntity {
  const MilestoneEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.category,
    required this.iconName,
  });

  final String id;
  final String title;
  final String? description;
  final DateTime date;
  final MilestoneCategory category;
  final String iconName;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MilestoneEntity &&
          id == other.id &&
          title == other.title &&
          description == other.description &&
          date == other.date &&
          category == other.category &&
          iconName == other.iconName;

  @override
  int get hashCode => Object.hash(id, title, description, date, category, iconName);
}
