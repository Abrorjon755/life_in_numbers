import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/message_entity.dart';

enum ChatAction { none, open, send, loadOlder }

@immutable
final class ChatCubitState {
  const ChatCubitState({
    this.status = Status.initial,
    this.action = ChatAction.none,
    this.messages = const <MessageEntity>[],
    this.loadingOlder = false,
    this.hasMoreOlder = true,
    this.errorMessage,
  });

  final Status status;
  final ChatAction action;
  final List<MessageEntity> messages;
  final bool loadingOlder;
  final bool hasMoreOlder;
  final String? errorMessage;

  ChatCubitState copyWith({
    Status? status,
    ChatAction? action,
    List<MessageEntity>? messages,
    bool? loadingOlder,
    bool? hasMoreOlder,
    String? errorMessage,
  }) => ChatCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    messages: messages ?? this.messages,
    loadingOlder: loadingOlder ?? this.loadingOlder,
    hasMoreOlder: hasMoreOlder ?? this.hasMoreOlder,
    errorMessage: errorMessage,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatCubitState &&
          status == other.status &&
          action == other.action &&
          loadingOlder == other.loadingOlder &&
          hasMoreOlder == other.hasMoreOlder &&
          errorMessage == other.errorMessage &&
          _listEq(messages, other.messages);

  bool _listEq(List<MessageEntity> a, List<MessageEntity> b) {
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
  int get hashCode => Object.hash(status, action, .hashAll(messages), loadingOlder, hasMoreOlder, errorMessage);
}
