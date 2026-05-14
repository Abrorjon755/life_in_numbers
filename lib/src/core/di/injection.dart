import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:local_source/local_source.dart';

import '../../common/constant/constants.dart';
import '../../features/auth/data/datasources/local/auth_local_data_source.dart';
import '../../features/auth/data/datasources/remote/auth_remote_data_source.dart';
import '../../features/auth/data/repository/auth_repository_impl.dart';
import '../../features/auth/domain/repository/auth_repository.dart';
import '../../features/auth/domain/usecase/login_use_case.dart';
import '../../features/auth/domain/usecase/logout_use_case.dart';
import '../../features/auth/domain/usecase/register_use_case.dart';
import '../../features/auth/presentation/bloc/auth_cubit.dart';
import '../../common/domain/birth_date_repository.dart';
import '../../features/dashboard/data/repository/birth_date_repository_impl.dart';
import '../../common/domain/usecase/persist_birth_date_use_case.dart';
import '../../features/dashboard/di/dashboard_injection.dart';
import '../../features/chat/di/chat_injection.dart';
import '../../features/friends/di/friends_injection.dart';
import '../../features/life_calendar/di/life_calendar_injection.dart';
import '../../features/life_stats/di/life_stats_injection.dart';
import '../../features/milestones/di/milestones_injection.dart';
import '../../features/search/di/search_injection.dart';
import '../../features/user_profile/di/user_profile_injection.dart';
import '../auth/auth_session_notifier.dart';
import '../constant/config.dart';
import '../firebase/firestore_service.dart';
import '../firebase/realtime_database_service.dart';
import '../shared/settings/data/repository/settings_repository_impl.dart';
import '../shared/settings/domain/repository/settings_repository.dart';
import '../storage/app_database.dart';

final GetIt sl = .instance;

Future<void> setupLocator() async {
  final localSource = await LocalSource.instance;
  sl.registerLazySingleton<LocalSource>(() => localSource);
  sl.registerLazySingleton<AuthSessionNotifier>(() => AuthSessionNotifier());
  final dio = await _initDio(localSource: localSource);
  sl.registerLazySingleton<Dio>(() => dio);

  sl.registerLazySingleton<AppDatabase>(AppDatabase.new);

  await _initSettings();
  await _initAuth();

  sl.registerLazySingleton<BirthDateRepository>(() => BirthDateRepositoryImpl(localSource: sl()));
  sl.registerLazySingleton<PersistBirthDateUseCase>(() => PersistBirthDateUseCase(repository: sl()));

  sl.registerLazySingleton<FirestoreService>(() => FirestoreService(firestore: .instance));
  sl.registerLazySingleton<RealtimeDatabaseService>(() => RealtimeDatabaseService(database: .instance));
  registerLifeStatsDependencies(sl);
  registerFriendsDependencies(sl);
  registerChatDependencies(sl);
  registerSearchDependencies(sl);
  registerDashboardDependencies(sl);
  registerLifeCalendarDependencies(sl);
  registerMilestonesDependencies(sl);
  registerUserProfileDependencies(sl);
}

Future<void> _initSettings() async {
  sl.registerLazySingleton<SettingsRepository>(() => SettingsRepositoryImpl(localSource: sl<LocalSource>()));
}

Future<void> _initAuth() async {
  sl.registerLazySingleton<AuthRemoteDataSource>(AuthRemoteDataSourceImpl.new);
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(localSource: sl<LocalSource>(), authSessionNotifier: sl<AuthSessionNotifier>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl<AuthRemoteDataSource>(), localDataSource: sl<AuthLocalDataSource>()),
  );
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(authRepository: sl<AuthRepository>()));
  sl.registerLazySingleton<RegisterUseCase>(() => RegisterUseCase(authRepository: sl<AuthRepository>()));
  sl.registerLazySingleton<LogoutUseCase>(() => LogoutUseCase(authRepository: sl<AuthRepository>()));
  sl.registerFactory<AuthCubit>(
    () => AuthCubit(
      loginUseCase: sl<LoginUseCase>(),
      registerUseCase: sl<RegisterUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
    ),
  );
}

Future<Dio> _initDio({required LocalSource localSource}) async {
  final dio = Dio(
    BaseOptions(
      baseUrl: Config.current().apiBaseUrl,
      connectTimeout: Constants.connectTimeout,
      receiveTimeout: Constants.receiveTimeout,
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers.addAll(<String, String>{
          if (localSource.accessToken.isNotEmpty) 'Authorization': 'Bearer ${localSource.accessToken}',
          'Application-Language': localSource.localization.languageCode,
        });
        handler.next(options);
      },
    ),
  );

  return dio;
}
