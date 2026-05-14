import 'package:get_it/get_it.dart';

import '../data/datasources/remote/search_remote_data_source.dart';
import '../data/repository/search_repository_impl.dart';
import '../domain/repository/search_repository.dart';
import '../domain/usecase/search_users_use_case.dart';
import '../presentation/cubit/search_cubit.dart';

void registerSearchDependencies(GetIt sl) {
  sl.registerLazySingleton<SearchRemoteDataSource>(() => SearchRemoteDataSource(firestore: sl()));
  sl.registerLazySingleton<SearchRepository>(() => SearchRepositoryImpl(remote: sl()));
  sl.registerLazySingleton<SearchUsersUseCase>(() => SearchUsersUseCase(repository: sl()));
  sl.registerFactory<SearchCubit>(() => SearchCubit(searchUsersUseCase: sl()));
}
