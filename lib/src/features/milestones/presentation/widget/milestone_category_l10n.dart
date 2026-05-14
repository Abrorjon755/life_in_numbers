import '../../../../core/localization/generated/app_localizations.dart';
import '../../domain/entities/milestone_entity.dart';

extension MilestoneCategoryX on MilestoneCategory {
  String localize(AppLocalizations l10n) => switch (this) {
    .education => l10n.milestoneCategoryEducation,
    .career => l10n.milestoneCategoryCareer,
    .relationship => l10n.milestoneCategoryRelationship,
    .travel => l10n.milestoneCategoryTravel,
    .health => l10n.milestoneCategoryHealth,
    .personal => l10n.milestoneCategoryPersonal,
    .other => l10n.milestoneCategoryOther,
  };
}
