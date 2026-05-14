import '../../../../core/error/error_handler.dart';
import '../repository/friends_repository.dart';

final class SendFriendRequestUseCase {
  const SendFriendRequestUseCase({required FriendsRepository repository}) : _repository = repository;

  final FriendsRepository _repository;

  Future<void> call({required String senderId, required String receiverId, required String senderDisplayName}) =>
      handleVoidRequest(
        () => _repository.sendRequest(senderId: senderId, receiverId: receiverId, senderDisplayName: senderDisplayName),
        name: 'SendFriendRequestUseCase',
      );
}
