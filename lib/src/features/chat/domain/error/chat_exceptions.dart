final class ChatAccessDeniedException implements Exception {
  ChatAccessDeniedException([this.message = 'Cannot access this conversation']);

  final String message;

  @override
  String toString() => message;
}

final class ChatNotFriendsException implements Exception {
  ChatNotFriendsException([this.message = 'You must be friends to chat']);

  final String message;

  @override
  String toString() => message;
}

final class ChatMessageEmptyException implements Exception {
  ChatMessageEmptyException([this.message = 'Message cannot be empty']);

  final String message;

  @override
  String toString() => message;
}
