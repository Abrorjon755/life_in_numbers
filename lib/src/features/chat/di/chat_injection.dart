import 'package:get_it/get_it.dart';

import '../data/datasources/remote/chat_remote_data_source.dart';
import '../data/repository/chat_repository_impl.dart';
import '../domain/repository/chat_repository.dart';
import '../domain/usecase/ensure_chat_use_case.dart';
import '../domain/usecase/load_older_messages_use_case.dart';
import '../domain/usecase/mark_messages_seen_use_case.dart';
import '../domain/usecase/send_message_use_case.dart';
import '../domain/usecase/watch_chats_use_case.dart';
import '../domain/usecase/watch_messages_use_case.dart';
import '../presentation/cubit/chat_cubit.dart';
import '../presentation/cubit/chat_list_cubit.dart';

void registerChatDependencies(GetIt sl) {
  sl.registerLazySingleton<ChatRemoteDataSource>(() => ChatRemoteDataSource(database: sl()));
  sl.registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(remote: sl()));
  sl.registerLazySingleton<WatchChatsUseCase>(() => WatchChatsUseCase(repository: sl()));
  sl.registerLazySingleton<WatchMessagesUseCase>(() => WatchMessagesUseCase(repository: sl()));
  sl.registerLazySingleton<SendMessageUseCase>(() => SendMessageUseCase(chatRepository: sl(), isFriendUseCase: sl()));
  sl.registerLazySingleton<EnsureChatUseCase>(() => EnsureChatUseCase(chatRepository: sl(), isFriendUseCase: sl()));
  sl.registerLazySingleton<MarkMessagesSeenUseCase>(() => MarkMessagesSeenUseCase(repository: sl()));
  sl.registerLazySingleton<LoadOlderMessagesUseCase>(() => LoadOlderMessagesUseCase(repository: sl()));
  sl.registerFactory<ChatListCubit>(() => ChatListCubit(watchChatsUseCase: sl()));
  sl.registerFactory<ChatCubit>(
    () => ChatCubit(
      watchMessagesUseCase: sl(),
      sendMessageUseCase: sl(),
      ensureChatUseCase: sl(),
      markMessagesSeenUseCase: sl(),
      loadOlderMessagesUseCase: sl(),
    ),
  );
}
