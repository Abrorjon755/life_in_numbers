import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/storage/app_database.dart';
import '../../domain/entities/milestone_entity.dart';

final class MilestoneModel {
  const MilestoneModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.category,
    required this.iconName,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String? description;
  final DateTime date;
  final String category;
  final String iconName;
  final DateTime createdAt;

  factory MilestoneModel.fromRow(MilestoneRow row) => MilestoneModel(
    id: row.id,
    title: row.title,
    description: row.description,
    date: row.date,
    category: row.category,
    iconName: row.iconName,
    createdAt: row.createdAt,
  );

  factory MilestoneModel.fromFirestoreMap(Map<String, Object?> json) {
    final Object? dateRaw = json['date'];
    final Object? createdRaw = json['createdAt'];
    return MilestoneModel(
      id: (json['id'] as String?) ?? '',
      title: (json['title'] as String?) ?? '',
      description: json['description'] as String?,
      date: _asDateTime(dateRaw),
      category: _categoryName(json['category'] as String?),
      iconName: (json['iconName'] as String?) ?? '',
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

  static String _categoryName(String? raw) {
    for (final MilestoneCategory v in MilestoneCategory.values) {
      if (v.name == raw) {
        return v.name;
      }
    }
    return MilestoneCategory.personal.name;
  }

  MilestoneEntity toEntity() => MilestoneEntity(
    id: id,
    title: title,
    description: description,
    date: date,
    category: MilestoneCategory.values.byName(category),
    iconName: iconName,
  );
}
