import '../../../../core/error/error_handler.dart';
import '../repository/friends_repository.dart';

final class GetFriendCountUseCase {
  const GetFriendCountUseCase({required FriendsRepository repository}) : _repository = repository;

  final FriendsRepository _repository;

  Future<int> call({required String uid}) =>
      handleRequest(() => _repository.friendCount(uid), name: 'GetFriendCountUseCase');
}
