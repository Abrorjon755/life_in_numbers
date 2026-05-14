import 'package:get_it/get_it.dart';

import '../data/datasources/remote/life_stats_remote_data_source.dart';
import '../data/repository/life_stats_repository_impl.dart';
import '../domain/repository/life_stats_repository.dart';
import '../domain/usecase/get_user_logged_life_stats_use_case.dart';
import '../domain/usecase/update_user_logged_life_stats_use_case.dart';
import '../presentation/cubit/user_logged_life_stats_cubit.dart';

void registerLifeStatsDependencies(GetIt sl) {
  sl.registerLazySingleton<LifeStatsRemoteDataSource>(() => LifeStatsRemoteDataSource(firestore: sl()));
  sl.registerLazySingleton<LifeStatsRepository>(() => LifeStatsRepositoryImpl(remote: sl(), localSource: sl()));
  sl.registerLazySingleton<GetUserLoggedLifeStatsUseCase>(() => GetUserLoggedLifeStatsUseCase(repository: sl()));
  sl.registerLazySingleton<UpdateUserLoggedLifeStatsUseCase>(() => UpdateUserLoggedLifeStatsUseCase(repository: sl()));
  sl.registerFactory<UserLoggedLifeStatsCubit>(() => UserLoggedLifeStatsCubit(getUserLoggedLifeStatsUseCase: sl()));
}
