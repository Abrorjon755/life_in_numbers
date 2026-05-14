import '../entities/search_user_result_entity.dart';

abstract interface class SearchRepository {
  Future<List<SearchUserResultEntity>> searchByUsernamePrefix(String prefix);
}
