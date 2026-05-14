import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/milestone_entity.dart';

enum MilestonesAction { none, load, add, delete }

@immutable
final class MilestonesCubitState {
  const MilestonesCubitState({
    this.status = Status.initial,
    this.action = MilestonesAction.none,
    this.items = const <MilestoneEntity>[],
    this.errorMessage,
  });

  final Status status;
  final MilestonesAction action;
  final List<MilestoneEntity> items;
  final String? errorMessage;

  MilestonesCubitState copyWith({
    Status? status,
    MilestonesAction? action,
    List<MilestoneEntity>? items,
    String? errorMessage,
  }) => MilestonesCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    items: items ?? this.items,
    errorMessage: errorMessage,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MilestonesCubitState &&
          status == other.status &&
          action == other.action &&
          items == other.items &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(status, action, items, errorMessage);
}
