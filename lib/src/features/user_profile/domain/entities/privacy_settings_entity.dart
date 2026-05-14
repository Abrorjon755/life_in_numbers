import 'package:flutter/foundation.dart';

@immutable
final class PrivacySettingsEntity {
  const PrivacySettingsEntity({required this.showStats, required this.showHabits, required this.showMilestones});

  final bool showStats;
  final bool showHabits;
  final bool showMilestones;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrivacySettingsEntity &&
          showStats == other.showStats &&
          showHabits == other.showHabits &&
          showMilestones == other.showMilestones;

  @override
  int get hashCode => Object.hash(showStats, showHabits, showMilestones);
}
