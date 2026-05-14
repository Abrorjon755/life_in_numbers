import '../../domain/entities/search_user_result_entity.dart';
import '../../domain/repository/search_repository.dart';
import '../datasources/remote/search_remote_data_source.dart';

final class SearchRepositoryImpl implements SearchRepository {
  const SearchRepositoryImpl({required SearchRemoteDataSource remote}) : _remote = remote;

  final SearchRemoteDataSource _remote;

  @override
  Future<List<SearchUserResultEntity>> searchByUsernamePrefix(String prefix) async {
    final List<Map<String, Object?>> raw = await _remote.searchByUsernamePrefix(prefix);
    return raw
        .map(
          (Map<String, Object?> json) => SearchUserResultEntity(
            uid: (json['uid'] as String?) ?? '',
            username: (json['username'] as String?) ?? '',
            displayName: (json['displayName'] as String?) ?? '',
            photoUrl: json['photoUrl'] as String?,
          ),
        )
        .toList();
  }
}
