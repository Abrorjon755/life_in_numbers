import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../../domain/entities/user_entity.dart';

final class UserModel {
  const UserModel({required this.id, required this.email, this.username = ''});

  final String id;
  final String email;
  final String username;

  factory UserModel.fromFirebaseUser(fb.User user, {String username = ''}) =>
      UserModel(id: user.uid, email: user.email ?? '', username: username);

  factory UserModel.fromJson(Map<String, Object?> json) => UserModel(
    id: (json['id'] as String?) ?? '',
    email: (json['email'] as String?) ?? '',
    username: (json['username'] as String?) ?? '',
  );

  Map<String, Object?> toJson() => <String, Object?>{'id': id, 'email': email, 'username': username};

  UserEntity toEntity() => UserEntity(id: id, email: email, username: username);
}
