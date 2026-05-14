import '../entities/message_entity.dart';
import '../repository/chat_repository.dart';

final class WatchMessagesUseCase {
  const WatchMessagesUseCase({required ChatRepository repository}) : _repository = repository;

  final ChatRepository _repository;

  Stream<List<MessageEntity>> call({required String chatId, int limitMessages = 50}) =>
      _repository.watchMessages(chatId: chatId, limitMessages: limitMessages);
}
