import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/auth_session_entity.dart';
import '../../domain/error/auth_exceptions.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasources/local/auth_local_data_source.dart';
import '../datasources/remote/auth_remote_data_source.dart';
import '../models/user_model.dart';

final class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  }) : _remote = remoteDataSource,
       _local = localDataSource;

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  @override
  bool get isAuthenticated => _local.isAuthenticated;

  @override
  Future<AuthSessionEntity> login({required String email, required String password}) async {
    try {
      final AuthRemoteSession remote = await _remote.signInWithEmailAndPassword(email: email, password: password);
      final session = AuthSessionEntity(
        accessToken: remote.idToken,
        refreshToken: '',
        user: UserModel(id: remote.uid, email: remote.email ?? email, username: '').toEntity(),
      );
      await saveSession(session);
      return session;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuth(e);
    }
  }

  @override
  Future<AuthSessionEntity> register({required String email, required String password}) async {
    try {
      final AuthRemoteSession remote = await _remote.createUserWithEmailAndPassword(email: email, password: password);
      final session = AuthSessionEntity(
        accessToken: remote.idToken,
        refreshToken: '',
        user: UserModel(id: remote.uid, email: remote.email ?? email, username: '').toEntity(),
      );
      await saveSession(session);
      return session;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuth(e);
    }
  }

  @override
  Future<void> saveSession(AuthSessionEntity session) => _localDataSourceSave(session);

  Future<void> _localDataSourceSave(AuthSessionEntity session) =>
      _local.saveSession(userId: session.user.id, accessToken: session.accessToken, refreshToken: session.refreshToken);

  @override
  Future<void> logout() async {
    await _remote.signOut();
    await _local.clearSession();
  }

  Exception _mapFirebaseAuth(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-email':
      case 'invalid-credential':
        return const InvalidCredentialsException();
      case 'email-already-in-use':
        return const EmailAlreadyInUseException();
      case 'weak-password':
        return const WeakPasswordException();
      case 'operation-not-allowed':
        return const EmailPasswordAuthDisabledException();
      case 'network-request-failed':
        return const AuthNetworkFailureException();
      case 'too-many-requests':
        return const AuthTooManyRequestsException();
      case 'user-disabled':
        return const UserDisabledException();
      case 'invalid-api-key':
      case 'app-not-authorized':
        return AuthOperationException(
          'Firebase configuration mismatch (${e.code}). Re-run flutterfire configure and reinstall the app with updated '
          'google-services.json / GoogleService-Info.plist.',
        );
      case 'internal-error':
        return AuthOperationException(
          'Firebase Auth returned an internal error. Usually this means Email/Password is off or the app does not match '
          'the Firebase project: enable Email/Password under Authentication → Sign-in method, verify bundle ID / '
          'application ID and config files, then rebuild. Raw code: ${e.code}',
        );
      default:
        final String? trimmed = e.message?.trim();
        final String human = (trimmed != null && trimmed.isNotEmpty) ? trimmed : 'Authentication failed';
        return AuthOperationException('$human (Firebase Auth code: ${e.code})');
    }
  }
}
