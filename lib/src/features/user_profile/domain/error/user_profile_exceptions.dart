final class UsernameAlreadyTakenException implements Exception {
  const UsernameAlreadyTakenException();

  @override
  String toString() => 'This username is already taken';
}

final class ProfileNotFoundException implements Exception {
  const ProfileNotFoundException();

  @override
  String toString() => 'Profile not found';
}
