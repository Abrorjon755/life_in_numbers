import '../../../../core/error/error_handler.dart';
import '../repository/friends_repository.dart';

final class RejectFriendRequestUseCase {
  const RejectFriendRequestUseCase({required FriendsRepository repository}) : _repository = repository;

  final FriendsRepository _repository;

  Future<void> call({required String requestDocId}) =>
      handleVoidRequest(() => _repository.rejectRequest(requestDocId), name: 'RejectFriendRequestUseCase');
}
