import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/chat_entity.dart';

enum ChatListAction { none, listen }

@immutable
final class ChatListCubitState {
  const ChatListCubitState({
    this.status = Status.initial,
    this.action = ChatListAction.none,
    this.chats = const <ChatEntity>[],
    this.errorMessage,
  });

  final Status status;
  final ChatListAction action;
  final List<ChatEntity> chats;
  final String? errorMessage;

  ChatListCubitState copyWith({
    Status? status,
    ChatListAction? action,
    List<ChatEntity>? chats,
    String? errorMessage,
  }) => ChatListCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    chats: chats ?? this.chats,
    errorMessage: errorMessage,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatListCubitState &&
          status == other.status &&
          action == other.action &&
          _listEq(chats, other.chats) &&
          errorMessage == other.errorMessage;

  bool _listEq(List<ChatEntity> a, List<ChatEntity> b) {
    if (a.length != b.length) {
      return false;
    }
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(status, action, .hashAll(chats), errorMessage);
}
