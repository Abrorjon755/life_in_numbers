import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/search_user_result_entity.dart';
import '../../domain/usecase/search_users_use_case.dart';
import 'search_cubit_state.dart';

enum SearchAction { none, search }

final class SearchCubit extends Cubit<SearchCubitState> {
  SearchCubit({required SearchUsersUseCase searchUsersUseCase})
    : _searchUsersUseCase = searchUsersUseCase,
      super(const SearchCubitState());

  final SearchUsersUseCase _searchUsersUseCase;

  Future<void> search(String prefix) async {
    if (prefix.trim().length < 2) {
      emit(state.copyWith(status: .success, results: const <SearchUserResultEntity>[], action: .search));
      return;
    }
    emit(state.copyWith(status: .loading, action: .search, errorMessage: null));
    try {
      final List<SearchUserResultEntity> r = await _searchUsersUseCase(prefix: prefix);
      emit(state.copyWith(status: .success, action: .search, results: r));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .search, errorMessage: e.toString()));
    }
  }
}
