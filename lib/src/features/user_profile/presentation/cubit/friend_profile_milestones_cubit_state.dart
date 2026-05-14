import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../../milestones/domain/entities/milestone_entity.dart';

@immutable
final class FriendProfileMilestonesState {
  const FriendProfileMilestonesState({
    this.status = Status.initial,
    this.items = const <MilestoneEntity>[],
    this.errorMessage,
  });

  final Status status;
  final List<MilestoneEntity> items;
  final String? errorMessage;

  FriendProfileMilestonesState copyWith({Status? status, List<MilestoneEntity>? items, String? errorMessage}) =>
      FriendProfileMilestonesState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FriendProfileMilestonesState &&
          status == other.status &&
          items == other.items &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(status, items, errorMessage);
}
