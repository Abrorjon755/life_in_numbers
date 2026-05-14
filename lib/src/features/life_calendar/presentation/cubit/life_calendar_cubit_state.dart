import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/week_entry_entity.dart';

enum LifeCalendarAction { none, load, save }

@immutable
final class LifeCalendarCubitState {
  const LifeCalendarCubitState({
    this.status = Status.initial,
    this.action = LifeCalendarAction.none,
    this.entries = const <WeekEntryEntity>[],
    this.birthDate,
    this.errorMessage,
  });

  final Status status;
  final LifeCalendarAction action;
  final List<WeekEntryEntity> entries;
  final DateTime? birthDate;
  final String? errorMessage;

  LifeCalendarCubitState copyWith({
    Status? status,
    LifeCalendarAction? action,
    List<WeekEntryEntity>? entries,
    DateTime? birthDate,
    String? errorMessage,
  }) => LifeCalendarCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    entries: entries ?? this.entries,
    birthDate: birthDate ?? this.birthDate,
    errorMessage: errorMessage,
  );

  Map<String, WeekEntryEntity> get entryByYearWeek => {
    for (final WeekEntryEntity e in entries) '${e.year}-${e.weekNumber}': e,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LifeCalendarCubitState &&
          status == other.status &&
          action == other.action &&
          entries == other.entries &&
          birthDate == other.birthDate &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(status, action, entries, birthDate, errorMessage);
}
