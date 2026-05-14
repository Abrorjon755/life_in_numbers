import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/user_profile_entity.dart';
import 'user_profile_cubit.dart';

@immutable
final class UserProfileCubitState {
  const UserProfileCubitState({
    this.status = Status.initial,
    this.action = UserProfileAction.none,
    this.profile,
    this.errorMessage,
  });

  final Status status;
  final UserProfileAction action;
  final UserProfileEntity? profile;
  final String? errorMessage;

  UserProfileCubitState copyWith({
    Status? status,
    UserProfileAction? action,
    UserProfileEntity? profile,
    String? errorMessage,
  }) => UserProfileCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    profile: profile ?? this.profile,
    errorMessage: errorMessage,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileCubitState &&
          status == other.status &&
          action == other.action &&
          profile == other.profile &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(status, action, profile, errorMessage);
}
