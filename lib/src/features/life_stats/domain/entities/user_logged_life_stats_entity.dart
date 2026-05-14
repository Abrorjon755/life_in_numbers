import 'package:flutter/foundation.dart';

@immutable
final class UserLoggedLifeStatsEntity {
  const UserLoggedLifeStatsEntity({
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

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserLoggedLifeStatsEntity &&
          totalDaysLived == other.totalDaysLived &&
          totalHoursSlept == other.totalHoursSlept &&
          totalMusicListeningHours == other.totalMusicListeningHours &&
          totalWorkoutsCompleted == other.totalWorkoutsCompleted &&
          totalBooksRead == other.totalBooksRead &&
          totalStepsWalked == other.totalStepsWalked &&
          totalScreenTimeHours == other.totalScreenTimeHours &&
          lastUpdated == other.lastUpdated;

  @override
  int get hashCode => Object.hash(
    totalDaysLived,
    totalHoursSlept,
    totalMusicListeningHours,
    totalWorkoutsCompleted,
    totalBooksRead,
    totalStepsWalked,
    totalScreenTimeHours,
    lastUpdated,
  );
}
