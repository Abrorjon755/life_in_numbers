import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/friend_entities.dart';
import 'friends_cubit.dart';

@immutable
final class FriendsCubitState {
  const FriendsCubitState({
    this.status = Status.initial,
    this.action = FriendsAction.none,
    this.friends = const <FriendEntity>[],
    this.incomingRequests = const <FriendRequestEntity>[],
    this.errorMessage,
  });

  final Status status;
  final FriendsAction action;
  final List<FriendEntity> friends;
  final List<FriendRequestEntity> incomingRequests;
  final String? errorMessage;

  FriendsCubitState copyWith({
    Status? status,
    FriendsAction? action,
    List<FriendEntity>? friends,
    List<FriendRequestEntity>? incomingRequests,
    String? errorMessage,
  }) => FriendsCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    friends: friends ?? this.friends,
    incomingRequests: incomingRequests ?? this.incomingRequests,
    errorMessage: errorMessage,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FriendsCubitState &&
          status == other.status &&
          action == other.action &&
          _listEq(friends, other.friends) &&
          _listEq(incomingRequests, other.incomingRequests) &&
          errorMessage == other.errorMessage;

  bool _listEq<T>(List<T> a, List<T> b) {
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
  int get hashCode => Object.hash(status, action, .hashAll(friends), .hashAll(incomingRequests), errorMessage);
}
