import 'package:firebase_auth/firebase_auth.dart';

final class AuthRemoteSession {
  const AuthRemoteSession({required this.uid, required this.email, required this.idToken});

  final String uid;
  final String? email;
  final String idToken;
}

abstract interface class AuthRemoteDataSource {
  const AuthRemoteDataSource();

  Future<AuthRemoteSession> signInWithEmailAndPassword({required String email, required String password});

  Future<AuthRemoteSession> createUserWithEmailAndPassword({required String email, required String password});

  Future<void> signOut();

  /// Returns Firebase Auth [User] if signed in.
  User? get currentUser;
}

final class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({FirebaseAuth? firebaseAuth}) : _authOverride = firebaseAuth;

  final FirebaseAuth? _authOverride;

  FirebaseAuth get _auth => _authOverride ?? .instance;

  @override
  User? get currentUser => _auth.currentUser;

  @override
  Future<AuthRemoteSession> createUserWithEmailAndPassword({required String email, required String password}) async {
    final UserCredential cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    final User? u = cred.user;
    if (u == null) {
      throw StateError('Firebase createUser returned null user');
    }
    final String? idToken = await u.getIdToken();
    return AuthRemoteSession(uid: u.uid, email: u.email, idToken: idToken ?? '');
  }

  @override
  Future<AuthRemoteSession> signInWithEmailAndPassword({required String email, required String password}) async {
    final UserCredential cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
    final User? u = cred.user;
    if (u == null) {
      throw StateError('Firebase signIn returned null user');
    }
    final String? idToken = await u.getIdToken();
    return AuthRemoteSession(uid: u.uid, email: u.email, idToken: idToken ?? '');
  }

  @override
  Future<void> signOut() => _auth.signOut();
}
