import '../../../../core/error/error_handler.dart';
import '../repository/friends_repository.dart';

final class AcceptFriendRequestUseCase {
  const AcceptFriendRequestUseCase({required FriendsRepository repository}) : _repository = repository;

  final FriendsRepository _repository;

  Future<void> call({required String requestDocId}) =>
      handleVoidRequest(() => _repository.acceptRequest(requestDocId), name: 'AcceptFriendRequestUseCase');
}
