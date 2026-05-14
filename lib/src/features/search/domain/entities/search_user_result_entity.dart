import 'package:flutter/foundation.dart';

@immutable
final class SearchUserResultEntity {
  const SearchUserResultEntity({required this.uid, required this.username, required this.displayName, this.photoUrl});

  final String uid;
  final String username;
  final String displayName;
  final String? photoUrl;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchUserResultEntity &&
          uid == other.uid &&
          username == other.username &&
          displayName == other.displayName &&
          photoUrl == other.photoUrl;

  @override
  int get hashCode => Object.hash(uid, username, displayName, photoUrl);
}
