import 'package:get_it/get_it.dart';

import '../domain/usecase/calculate_life_stats_use_case.dart';
import '../presentation/cubit/dashboard_cubit.dart';

void registerDashboardDependencies(GetIt sl) {
  sl.registerLazySingleton<CalculateLifeStatsUseCase>(() => CalculateLifeStatsUseCase(birthDateRepository: sl()));
  sl.registerFactory<DashboardCubit>(() => DashboardCubit(calculateLifeStatsUseCase: sl(), birthDateRepository: sl()));
}
