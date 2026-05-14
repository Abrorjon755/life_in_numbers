import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/life_stats_entity.dart';

enum DashboardAction { none, refresh }

@immutable
final class DashboardCubitState {
  const DashboardCubitState({
    this.status = Status.initial,
    this.action = DashboardAction.none,
    this.stats,
    this.errorMessage,
  });

  final Status status;
  final DashboardAction action;
  final LifeStatsEntity? stats;
  final String? errorMessage;

  DashboardCubitState copyWith({
    Status? status,
    DashboardAction? action,
    LifeStatsEntity? stats,
    String? errorMessage,
  }) => DashboardCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    stats: stats ?? this.stats,
    errorMessage: errorMessage,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DashboardCubitState &&
          status == other.status &&
          action == other.action &&
          stats == other.stats &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(status, action, stats, errorMessage);
}
