import '../../domain/entities/privacy_settings_entity.dart';

final class PrivacySettingsModel {
  const PrivacySettingsModel({required this.showStats, required this.showHabits, required this.showMilestones});

  final bool showStats;
  final bool showHabits;
  final bool showMilestones;

  factory PrivacySettingsModel.fromJson(Map<String, Object?> json) => PrivacySettingsModel(
    showStats: json['showStats'] as bool? ?? true,
    showHabits: json['showHabits'] as bool? ?? true,
    showMilestones: json['showMilestones'] as bool? ?? true,
  );

  Map<String, Object?> toJson() => <String, Object?>{
    'showStats': showStats,
    'showHabits': showHabits,
    'showMilestones': showMilestones,
  };

  PrivacySettingsEntity toEntity() =>
      PrivacySettingsEntity(showStats: showStats, showHabits: showHabits, showMilestones: showMilestones);

  static PrivacySettingsModel defaultModel() =>
      const PrivacySettingsModel(showStats: true, showHabits: true, showMilestones: true);
}
