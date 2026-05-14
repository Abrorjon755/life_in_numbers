import 'package:firebase_database/firebase_database.dart';

/// Thin wrapper over [FirebaseDatabase] for DI and testing.
final class RealtimeDatabaseService {
  const RealtimeDatabaseService({required FirebaseDatabase database}) : _database = database;

  final FirebaseDatabase _database;

  FirebaseDatabase get instance => _database;
}
