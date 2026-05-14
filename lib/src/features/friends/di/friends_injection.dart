import 'package:get_it/get_it.dart';

import '../data/datasources/remote/friends_remote_data_source.dart';
import '../data/repository/friends_repository_impl.dart';
import '../domain/repository/friends_repository.dart';
import '../domain/usecase/accept_friend_request_use_case.dart';
import '../domain/usecase/get_friend_count_use_case.dart';
import '../domain/usecase/get_friends_use_case.dart';
import '../domain/usecase/get_incoming_friend_requests_use_case.dart';
import '../domain/usecase/is_friend_use_case.dart';
import '../domain/usecase/reject_friend_request_use_case.dart';
import '../domain/usecase/send_friend_request_use_case.dart';
import '../presentation/cubit/friends_cubit.dart';

void registerFriendsDependencies(GetIt sl) {
  sl.registerLazySingleton<FriendsRemoteDataSource>(() => FriendsRemoteDataSource(firestore: sl()));
  sl.registerLazySingleton<FriendsRepository>(() => FriendsRepositoryImpl(remote: sl()));
  sl.registerLazySingleton<GetFriendsUseCase>(() => GetFriendsUseCase(repository: sl()));
  sl.registerLazySingleton<GetIncomingFriendRequestsUseCase>(() => GetIncomingFriendRequestsUseCase(repository: sl()));
  sl.registerLazySingleton<SendFriendRequestUseCase>(() => SendFriendRequestUseCase(repository: sl()));
  sl.registerLazySingleton<AcceptFriendRequestUseCase>(() => AcceptFriendRequestUseCase(repository: sl()));
  sl.registerLazySingleton<RejectFriendRequestUseCase>(() => RejectFriendRequestUseCase(repository: sl()));
  sl.registerLazySingleton<IsFriendUseCase>(() => IsFriendUseCase(repository: sl()));
  sl.registerLazySingleton<GetFriendCountUseCase>(() => GetFriendCountUseCase(repository: sl()));
  sl.registerFactory<FriendsCubit>(
    () => FriendsCubit(
      getFriendsUseCase: sl(),
      getIncomingFriendRequestsUseCase: sl(),
      acceptFriendRequestUseCase: sl(),
      rejectFriendRequestUseCase: sl(),
    ),
  );
}
