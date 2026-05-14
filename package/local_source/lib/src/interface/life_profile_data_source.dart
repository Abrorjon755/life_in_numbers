part of '../local_source.dart';

/// {@template life_profile_data_source_mixin}
/// Birth date and onboarding completion for Life in Numbers.
/// {@endtemplate}
base mixin LifeProfileDataSourceMixin on PreferenceDao {
  PreferenceEntry<int> get _birthDateMillisKey => intEntry(key: 'life.birth_date_ms');

  /// User birth date; null until onboarding completes.
  DateTime? get birthDate {
    final int? ms = readFromCache<int>(_birthDateMillisKey);
    if (ms == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(ms);
  }

  Future<void> setBirthDate(DateTime date) async {
    final int milli = date.millisecondsSinceEpoch;
    cache[_birthDateMillisKey.key] = milli;
    await _birthDateMillisKey.set(milli);
  }

  bool get isOnboardingComplete => birthDate != null;
}
