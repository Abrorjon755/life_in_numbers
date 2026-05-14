/// Read/write access to the user birth date for life calculations (local cache; hydrate from profile when needed).
abstract interface class BirthDateRepository {
  DateTime? get birthDate;

  Future<void> persistBirthDate(DateTime date);
}
