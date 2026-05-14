enum WeekMood { productive, happy, bad, travel, empty }

extension WeekMoodSerialization on WeekMood {
  String get storageKey => name;
}

WeekMood? weekMoodFromStorage(String? key) {
  if (key == null) return null;
  for (final WeekMood m in WeekMood.values) {
    if (m.name == key) return m;
  }
  return null;
}
