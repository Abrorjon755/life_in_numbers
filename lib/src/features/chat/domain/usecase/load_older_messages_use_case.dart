import '../../../../core/error/error_handler.dart';
import '../entities/message_entity.dart';
import '../repository/chat_repository.dart';

final class LoadOlderMessagesUseCase {
  const LoadOlderMessagesUseCase({required ChatRepository repository}) : _repository = repository;

  final ChatRepository _repository;

  Future<List<MessageEntity>> call({required String chatId, required int beforeCreatedAtMillis, int limit = 30}) =>
      handleRequest(
        () => _repository.loadOlderMessages(chatId: chatId, beforeCreatedAtMillis: beforeCreatedAtMillis, limit: limit),
        name: 'LoadOlderMessagesUseCase',
      );
}
