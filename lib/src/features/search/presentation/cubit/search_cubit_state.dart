import 'package:flutter/foundation.dart';

import '../../../../common/data/enums/bloc_status_enum.dart';
import '../../domain/entities/search_user_result_entity.dart';
import 'search_cubit.dart';

@immutable
final class SearchCubitState {
  const SearchCubitState({
    this.status = Status.initial,
    this.action = SearchAction.none,
    this.results = const <SearchUserResultEntity>[],
    this.errorMessage,
  });

  final Status status;
  final SearchAction action;
  final List<SearchUserResultEntity> results;
  final String? errorMessage;

  SearchCubitState copyWith({
    Status? status,
    SearchAction? action,
    List<SearchUserResultEntity>? results,
    String? errorMessage,
  }) => SearchCubitState(
    status: status ?? this.status,
    action: action ?? this.action,
    results: results ?? this.results,
    errorMessage: errorMessage,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchCubitState &&
          status == other.status &&
          action == other.action &&
          results == other.results &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(status, action, results, errorMessage);
}
