import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/user_logged_life_stats_entity.dart';
import 'user_logged_life_stats_cubit.dart';

@immutable
final class UserLoggedLifeStatsCubitState {
  const UserLoggedLifeStatsCubitState({
    this.status = Status.initial,
    this.action = LifeStatsCubitAction.none,
    this.stats,
    this.errorMessage,
  });

  final Status status;
  final LifeStatsCubitAction action;
  final UserLoggedLifeStatsEntity? stats;
  final String? errorMessage;

  UserLoggedLifeStatsCubitState copyWith({
    Status? status,
    LifeStatsCubitAction? action,
    UserLoggedLifeStatsEntity? stats,
    String? errorMessage,
  }) => UserLoggedLifeStatsCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    stats: stats ?? this.stats,
    errorMessage: errorMessage,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserLoggedLifeStatsCubitState &&
          status == other.status &&
          action == other.action &&
          stats == other.stats &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(status, action, stats, errorMessage);
}
