final class MissingBirthDateException implements Exception {
  const MissingBirthDateException();

  @override
  String toString() => 'Birth date is not set.';
}
