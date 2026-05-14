import '../../../../core/error/error_handler.dart';
import '../entities/friend_entities.dart';
import '../repository/friends_repository.dart';

final class GetIncomingFriendRequestsUseCase {
  const GetIncomingFriendRequestsUseCase({required FriendsRepository repository}) : _repository = repository;

  final FriendsRepository _repository;

  Future<List<FriendRequestEntity>> call({required String myUid}) =>
      handleRequest(() => _repository.getIncomingRequests(myUid), name: 'GetIncomingFriendRequestsUseCase');
}
