import '../../../../core/error/error_handler.dart';
import '../entities/search_user_result_entity.dart';
import '../repository/search_repository.dart';

final class SearchUsersUseCase {
  const SearchUsersUseCase({required SearchRepository repository}) : _repository = repository;

  final SearchRepository _repository;

  Future<List<SearchUserResultEntity>> call({required String prefix}) =>
      handleRequest(() => _repository.searchByUsernamePrefix(prefix), name: 'SearchUsersUseCase');
}
