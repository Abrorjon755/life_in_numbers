import 'package:get_it/get_it.dart';
import 'package:local_source/local_source.dart';

import '../data/datasources/local/milestones_local_data_source.dart';
import '../data/datasources/remote/milestones_remote_data_source.dart';
import '../data/repository/milestones_repository_impl.dart';
import '../domain/repository/milestones_repository.dart';
import '../domain/usecase/add_milestone_use_case.dart';
import '../domain/usecase/delete_milestone_use_case.dart';
import '../domain/usecase/get_milestones_for_user_use_case.dart';
import '../domain/usecase/get_milestones_use_case.dart';
import '../presentation/cubit/milestones_cubit.dart';

void registerMilestonesDependencies(GetIt sl) {
  sl.registerLazySingleton<MilestonesLocalDataSource>(() => MilestonesLocalDataSource(database: sl()));
  sl.registerLazySingleton<MilestonesRemoteDataSource>(() => MilestonesRemoteDataSource(firestore: sl()));
  sl.registerLazySingleton<MilestonesRepository>(
    () => MilestonesRepositoryImpl(localDataSource: sl(), remoteDataSource: sl(), localSource: sl<LocalSource>()),
  );
  sl.registerLazySingleton<GetMilestonesUseCase>(() => GetMilestonesUseCase(repository: sl()));
  sl.registerLazySingleton<GetMilestonesForUserUseCase>(() => GetMilestonesForUserUseCase(repository: sl()));
  sl.registerLazySingleton<AddMilestoneUseCase>(() => AddMilestoneUseCase(repository: sl()));
  sl.registerLazySingleton<DeleteMilestoneUseCase>(() => DeleteMilestoneUseCase(repository: sl()));
  sl.registerFactory<MilestonesCubit>(
    () => MilestonesCubit(getMilestonesUseCase: sl(), addMilestoneUseCase: sl(), deleteMilestoneUseCase: sl()),
  );
}
