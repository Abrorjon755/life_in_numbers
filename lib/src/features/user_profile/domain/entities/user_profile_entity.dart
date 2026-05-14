import 'package:flutter/foundation.dart';

import 'privacy_settings_entity.dart';

@immutable
final class UserProfileEntity {
  const UserProfileEntity({
    required this.uid,
    required this.username,
    required this.usernameLower,
    required this.displayName,
    this.photoUrl,
    this.bio,
    required this.birthDate,
    required this.createdAt,
    required this.privacy,
  });

  final String uid;
  final String username;
  final String usernameLower;
  final String displayName;
  final String? photoUrl;
  final String? bio;
  final DateTime birthDate;
  final DateTime createdAt;
  final PrivacySettingsEntity privacy;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileEntity &&
          uid == other.uid &&
          username == other.username &&
          usernameLower == other.usernameLower &&
          displayName == other.displayName &&
          photoUrl == other.photoUrl &&
          bio == other.bio &&
          birthDate == other.birthDate &&
          createdAt == other.createdAt &&
          privacy == other.privacy;

  @override
  int get hashCode =>
      Object.hash(uid, username, usernameLower, displayName, photoUrl, bio, birthDate, createdAt, privacy);
}
