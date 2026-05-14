import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/friend_entities.dart';
import '../../domain/usecase/accept_friend_request_use_case.dart';
import '../../domain/usecase/get_friends_use_case.dart';
import '../../domain/usecase/get_incoming_friend_requests_use_case.dart';
import '../../domain/usecase/reject_friend_request_use_case.dart';
import 'friends_cubit_state.dart';

enum FriendsAction { none, load, respond }

final class FriendsCubit extends Cubit<FriendsCubitState> {
  FriendsCubit({
    required GetFriendsUseCase getFriendsUseCase,
    required GetIncomingFriendRequestsUseCase getIncomingFriendRequestsUseCase,
    required AcceptFriendRequestUseCase acceptFriendRequestUseCase,
    required RejectFriendRequestUseCase rejectFriendRequestUseCase,
  }) : _getFriendsUseCase = getFriendsUseCase,
       _getIncomingFriendRequestsUseCase = getIncomingFriendRequestsUseCase,
       _acceptFriendRequestUseCase = acceptFriendRequestUseCase,
       _rejectFriendRequestUseCase = rejectFriendRequestUseCase,
       super(const FriendsCubitState());

  final GetFriendsUseCase _getFriendsUseCase;
  final GetIncomingFriendRequestsUseCase _getIncomingFriendRequestsUseCase;
  final AcceptFriendRequestUseCase _acceptFriendRequestUseCase;
  final RejectFriendRequestUseCase _rejectFriendRequestUseCase;

  Future<void> load(String uid) async {
    if (state.status.isLoading) {
      return;
    }
    emit(state.copyWith(status: .loading, action: .load, errorMessage: null));
    try {
      final List<FriendEntity> friends = await _getFriendsUseCase(uid: uid);
      final List<FriendRequestEntity> incoming = await _getIncomingFriendRequestsUseCase(myUid: uid);
      emit(state.copyWith(status: .success, action: .load, friends: friends, incomingRequests: incoming));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .load, errorMessage: e.toString()));
    }
  }

  Future<void> accept(String requestDocId, String uid) async {
    emit(state.copyWith(status: .loading, action: .respond, errorMessage: null));
    try {
      await _acceptFriendRequestUseCase(requestDocId: requestDocId);
      await load(uid);
    } catch (e) {
      emit(state.copyWith(status: .error, action: .respond, errorMessage: e.toString()));
    }
  }

  Future<void> reject(String requestDocId, String uid) async {
    emit(state.copyWith(status: .loading, action: .respond, errorMessage: null));
    try {
      await _rejectFriendRequestUseCase(requestDocId: requestDocId);
      await load(uid);
    } catch (e) {
      emit(state.copyWith(status: .error, action: .respond, errorMessage: e.toString()));
    }
  }
}
