import '../../../../core/error/error_handler.dart';
import '../repository/friends_repository.dart';

final class IsFriendUseCase {
  const IsFriendUseCase({required FriendsRepository repository}) : _repository = repository;

  final FriendsRepository _repository;

  Future<bool> call({required String myUid, required String otherUid}) => handleRequest(
    () => _repository.isFriend(myUid: myUid, otherUid: otherUid),
    name: 'IsFriendUseCase',
  );
}
