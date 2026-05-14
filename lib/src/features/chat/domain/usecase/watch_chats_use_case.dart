import '../entities/chat_entity.dart';
import '../repository/chat_repository.dart';

final class WatchChatsUseCase {
  const WatchChatsUseCase({required ChatRepository repository}) : _repository = repository;

  final ChatRepository _repository;

  Stream<List<ChatEntity>> call({required String uid}) => _repository.watchChats(uid: uid);
}
