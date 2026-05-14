final class InvalidCredentialsException implements Exception {
  const InvalidCredentialsException();

  @override
  String toString() => 'Invalid email or password';
}

final class EmailAlreadyInUseException implements Exception {
  const EmailAlreadyInUseException();

  @override
  String toString() => 'This email is already registered';
}

final class WeakPasswordException implements Exception {
  const WeakPasswordException();

  @override
  String toString() => 'Password is too weak';
}

/// Email/password provider is disabled for this Firebase project.
final class EmailPasswordAuthDisabledException implements Exception {
  const EmailPasswordAuthDisabledException();

  @override
  String toString() =>
      'Email/password sign-in is disabled. In Firebase Console open Authentication → Sign-in method and enable Email/Password.';
}

final class AuthNetworkFailureException implements Exception {
  const AuthNetworkFailureException();

  @override
  String toString() => 'Network error. Check your connection and try again.';
}

final class AuthTooManyRequestsException implements Exception {
  const AuthTooManyRequestsException();

  @override
  String toString() => 'Too many attempts. Wait a moment and try again.';
}

final class UserDisabledException implements Exception {
  const UserDisabledException();

  @override
  String toString() => 'This account has been disabled.';
}

final class AuthOperationException implements Exception {
  const AuthOperationException(this.message);

  final String message;

  @override
  String toString() => message;
}
