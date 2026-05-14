final class UserEntity {
  const UserEntity({required this.id, required this.email, this.username = ''});

  final String id;
  final String email;
  final String username;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserEntity &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email &&
          username == other.username;

  @override
  int get hashCode => id.hashCode ^ email.hashCode ^ username.hashCode;
}
