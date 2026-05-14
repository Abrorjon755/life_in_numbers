import 'package:get_it/get_it.dart';

import '../../milestones/domain/usecase/get_milestones_for_user_use_case.dart';
import '../data/datasources/remote/user_profile_remote_data_source.dart';
import '../data/repository/user_profile_repository_impl.dart';
import '../domain/repository/user_profile_repository.dart';
import '../domain/usecase/check_username_available_use_case.dart';
import '../domain/usecase/create_user_profile_use_case.dart';
import '../domain/usecase/get_user_profile_use_case.dart';
import '../domain/usecase/hydrate_local_birth_date_use_case.dart';
import '../domain/usecase/initialize_user_life_stats_use_case.dart';
import '../domain/usecase/update_privacy_settings_use_case.dart';
import '../domain/usecase/update_user_profile_use_case.dart';
import '../domain/usecase/user_has_firestore_profile_use_case.dart';
import '../presentation/cubit/friend_profile_milestones_cubit.dart';
import '../presentation/cubit/user_profile_cubit.dart';

void registerUserProfileDependencies(GetIt sl) {
  sl.registerLazySingleton<UserProfileRemoteDataSource>(() => UserProfileRemoteDataSource(firestore: sl()));
  sl.registerLazySingleton<UserProfileRepository>(() => UserProfileRepositoryImpl(remote: sl()));
  sl.registerLazySingleton<GetUserProfileUseCase>(() => GetUserProfileUseCase(repository: sl()));
  sl.registerLazySingleton<CreateUserProfileUseCase>(() => CreateUserProfileUseCase(repository: sl()));
  sl.registerLazySingleton<UpdateUserProfileUseCase>(() => UpdateUserProfileUseCase(repository: sl()));
  sl.registerLazySingleton<UpdatePrivacySettingsUseCase>(() => UpdatePrivacySettingsUseCase(repository: sl()));
  sl.registerLazySingleton<CheckUsernameAvailableUseCase>(() => CheckUsernameAvailableUseCase(repository: sl()));
  sl.registerLazySingleton<UserHasFirestoreProfileUseCase>(() => UserHasFirestoreProfileUseCase(repository: sl()));
  sl.registerLazySingleton<InitializeUserLifeStatsUseCase>(() => InitializeUserLifeStatsUseCase(repository: sl()));
  sl.registerLazySingleton<HydrateLocalBirthDateUseCase>(
    () => HydrateLocalBirthDateUseCase(getUserProfileUseCase: sl(), persistBirthDateUseCase: sl()),
  );
  sl.registerFactory<UserProfileCubit>(
    () => UserProfileCubit(
      getUserProfileUseCase: sl(),
      updateUserProfileUseCase: sl(),
      updatePrivacySettingsUseCase: sl(),
      persistBirthDateUseCase: sl(),
    ),
  );
  sl.registerFactory<FriendProfileMilestonesCubit>(
    () => FriendProfileMilestonesCubit(getMilestonesForUserUseCase: sl<GetMilestonesForUserUseCase>()),
  );
}
