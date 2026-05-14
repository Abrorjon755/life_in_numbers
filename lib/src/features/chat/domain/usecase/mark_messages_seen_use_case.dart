import '../../../../core/error/error_handler.dart';
import '../repository/chat_repository.dart';

final class MarkMessagesSeenUseCase {
  const MarkMessagesSeenUseCase({required ChatRepository repository}) : _repository = repository;

  final ChatRepository _repository;

  Future<void> call({required String chatId, required String currentUid}) async {
    await handleVoidRequest(
      () => _repository.markMessagesSeen(chatId: chatId, currentUid: currentUid),
      name: 'MarkMessagesSeenUseCase',
    );
  }
}
