import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/user_logged_life_stats_entity.dart';

final class UserLoggedLifeStatsModel {
  const UserLoggedLifeStatsModel({
    required this.totalDaysLived,
    required this.totalHoursSlept,
    required this.totalMusicListeningHours,
    required this.totalWorkoutsCompleted,
    required this.totalBooksRead,
    required this.totalStepsWalked,
    required this.totalScreenTimeHours,
    required this.lastUpdated,
  });

  final int totalDaysLived;
  final double totalHoursSlept;
  final double totalMusicListeningHours;
  final int totalWorkoutsCompleted;
  final int totalBooksRead;
  final int totalStepsWalked;
  final double totalScreenTimeHours;
  final DateTime lastUpdated;

  factory UserLoggedLifeStatsModel.fromJson(Map<String, Object?> json) {
    final Object? lu = json['lastUpdated'];
    return UserLoggedLifeStatsModel(
      totalDaysLived: (json['totalDaysLived'] as num?)?.round() ?? 0,
      totalHoursSlept: (json['totalHoursSlept'] as num?)?.toDouble() ?? 0,
      totalMusicListeningHours: (json['totalMusicListeningHours'] as num?)?.toDouble() ?? 0,
      totalWorkoutsCompleted: (json['totalWorkoutsCompleted'] as num?)?.round() ?? 0,
      totalBooksRead: (json['totalBooksRead'] as num?)?.round() ?? 0,
      totalStepsWalked: (json['totalStepsWalked'] as num?)?.round() ?? 0,
      totalScreenTimeHours: (json['totalScreenTimeHours'] as num?)?.toDouble() ?? 0,
      lastUpdated: _asDateTime(lu),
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

  UserLoggedLifeStatsEntity toEntity() => UserLoggedLifeStatsEntity(
    totalDaysLived: totalDaysLived,
    totalHoursSlept: totalHoursSlept,
    totalMusicListeningHours: totalMusicListeningHours,
    totalWorkoutsCompleted: totalWorkoutsCompleted,
    totalBooksRead: totalBooksRead,
    totalStepsWalked: totalStepsWalked,
    totalScreenTimeHours: totalScreenTimeHours,
    lastUpdated: lastUpdated,
  );
}
