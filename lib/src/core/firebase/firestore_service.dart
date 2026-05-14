import 'package:cloud_firestore/cloud_firestore.dart';

/// Thin wrapper over [FirebaseFirestore] for DI and testing.
final class FirestoreService {
  const FirestoreService({required FirebaseFirestore firestore}) : _firestore = firestore;

  final FirebaseFirestore _firestore;

  FirebaseFirestore get instance => _firestore;
}
