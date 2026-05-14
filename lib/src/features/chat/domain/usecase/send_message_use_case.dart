import '../../../../core/error/error_handler.dart';
import '../../../friends/domain/usecase/is_friend_use_case.dart';
import '../error/chat_exceptions.dart';
import '../repository/chat_repository.dart';

final class SendMessageUseCase {
  const SendMessageUseCase({required ChatRepository chatRepository, required IsFriendUseCase isFriendUseCase})
    : _chatRepository = chatRepository,
      _isFriendUseCase = isFriendUseCase;

  final ChatRepository _chatRepository;
  final IsFriendUseCase _isFriendUseCase;

  Future<void> call({
    required String senderId,
    required String receiverId,
    required String text,
    required String senderDisplayName,
    String? senderPhotoUrl,
    required String receiverDisplayName,
    String? receiverPhotoUrl,
  }) async {
    final String trimmed = text.trim();
    if (trimmed.isEmpty) {
      throw ChatMessageEmptyException();
    }
    final bool friends = await _isFriendUseCase(myUid: senderId, otherUid: receiverId);
    if (!friends) {
      throw ChatNotFriendsException();
    }
    await handleVoidRequest(
      () => _chatRepository.sendMessage(
        senderId: senderId,
        receiverId: receiverId,
        text: trimmed,
        senderDisplayName: senderDisplayName,
        senderPhotoUrl: senderPhotoUrl,
        receiverDisplayName: receiverDisplayName,
        receiverPhotoUrl: receiverPhotoUrl,
      ),
      name: 'SendMessageUseCase.send',
    );
  }
}
