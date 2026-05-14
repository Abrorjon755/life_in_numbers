import 'package:get_it/get_it.dart';
import 'package:local_source/local_source.dart';

import '../../../common/domain/birth_date_repository.dart';
import '../data/datasources/local/life_calendar_local_data_source.dart';
import '../data/datasources/remote/life_calendar_remote_data_source.dart';
import '../data/repository/life_calendar_repository_impl.dart';
import '../domain/repository/life_calendar_repository.dart';
import '../domain/usecase/get_week_entries_use_case.dart';
import '../domain/usecase/save_week_entry_use_case.dart';
import '../presentation/cubit/life_calendar_cubit.dart';

void registerLifeCalendarDependencies(GetIt sl) {
  sl.registerLazySingleton<LifeCalendarLocalDataSource>(() => LifeCalendarLocalDataSource(database: sl()));
  sl.registerLazySingleton<LifeCalendarRemoteDataSource>(() => LifeCalendarRemoteDataSource(firestore: sl()));
  sl.registerLazySingleton<LifeCalendarRepository>(
    () => LifeCalendarRepositoryImpl(localDataSource: sl(), remoteDataSource: sl(), localSource: sl<LocalSource>()),
  );
  sl.registerLazySingleton<GetWeekEntriesUseCase>(() => GetWeekEntriesUseCase(repository: sl()));
  sl.registerLazySingleton<SaveWeekEntryUseCase>(() => SaveWeekEntryUseCase(repository: sl()));
  sl.registerFactory<LifeCalendarCubit>(
    () => LifeCalendarCubit(
      getWeekEntriesUseCase: sl(),
      saveWeekEntryUseCase: sl(),
      birthDateRepository: sl<BirthDateRepository>(),
    ),
  );
}
