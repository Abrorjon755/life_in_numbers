import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/user_profile_entity.dart';
import 'privacy_settings_model.dart';

final class UserProfileModel {
  const UserProfileModel({
    required this.uid,
    required this.username,
    required this.usernameLower,
    required this.displayName,
    this.photoUrl,
    this.bio,
    required this.birthDate,
    required this.createdAt,
    required this.privacy,
    this.email,
  });

  final String uid;
  final String username;
  final String usernameLower;
  final String displayName;
  final String? photoUrl;
  final String? bio;
  final DateTime birthDate;
  final DateTime createdAt;
  final PrivacySettingsModel privacy;
  final String? email;

  factory UserProfileModel.fromFirestore(String uid, Map<String, Object?> json) {
    final Object? birth = json['birthDate'];
    final Object? created = json['createdAt'];
    return UserProfileModel(
      uid: uid,
      username: (json['username'] as String?) ?? '',
      usernameLower: (json['usernameLower'] as String?) ?? '',
      displayName: (json['displayName'] as String?) ?? '',
      photoUrl: json['photoUrl'] as String?,
      bio: json['bio'] as String?,
      birthDate: _tsToDate(birth),
      createdAt: _tsToDate(created),
      privacy: PrivacySettingsModel.fromJson(
        ((json['privacy'] as Map?) ?? const <Object?, Object?>{}).cast<String, Object?>(),
      ),
      email: json['email'] as String?,
    );
  }

  static DateTime _tsToDate(Object? value) {
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is DateTime) {
      return value;
    }
    return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
  }

  UserProfileEntity toEntity() => UserProfileEntity(
    uid: uid,
    username: username,
    usernameLower: usernameLower,
    displayName: displayName,
    photoUrl: photoUrl,
    bio: bio,
    birthDate: birthDate,
    createdAt: createdAt,
    privacy: privacy.toEntity(),
  );
}
