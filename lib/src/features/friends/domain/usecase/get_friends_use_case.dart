import '../../../../core/error/error_handler.dart';
import '../entities/friend_entities.dart';
import '../repository/friends_repository.dart';

final class GetFriendsUseCase {
  const GetFriendsUseCase({required FriendsRepository repository}) : _repository = repository;

  final FriendsRepository _repository;

  Future<List<FriendEntity>> call({required String uid}) =>
      handleRequest(() => _repository.getFriends(uid), name: 'GetFriendsUseCase');
}
