import '../../../../core/error/error_handler.dart';
import '../../../friends/domain/usecase/is_friend_use_case.dart';
import '../error/chat_exceptions.dart';
import '../repository/chat_repository.dart';
import '../utils/chat_id.dart';

final class EnsureChatUseCase {
  const EnsureChatUseCase({required ChatRepository chatRepository, required IsFriendUseCase isFriendUseCase})
    : _chatRepository = chatRepository,
      _isFriendUseCase = isFriendUseCase;

  final ChatRepository _chatRepository;
  final IsFriendUseCase _isFriendUseCase;

  Future<void> call({required String chatId, required String currentUid, required String otherUid}) async {
    final String expected = buildDeterministicChatId(currentUid, otherUid);
    if (chatId != expected) {
      throw ChatAccessDeniedException();
    }
    final bool friends = await _isFriendUseCase(myUid: currentUid, otherUid: otherUid);
    if (!friends) {
      throw ChatNotFriendsException();
    }
    await handleVoidRequest(
      () => _chatRepository.ensureChat(currentUid: currentUid, otherUid: otherUid),
      name: 'EnsureChatUseCase',
    );
  }
}
