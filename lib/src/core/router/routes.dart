import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:firebase_core/firebase_core.dart' show FirebaseException;
import 'package:go_router/go_router.dart';
import 'package:local_source/local_source.dart';

import '../../common/extensions/extensions.dart';
import '../../features/auth/presentation/bloc/auth_cubit.dart';
import '../../features/auth/presentation/screen/login_screen.dart';
import '../../features/auth/presentation/screen/register_screen.dart';
import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/dashboard/presentation/screen/dashboard_screen.dart';
import '../../features/friends/presentation/cubit/friends_cubit.dart';
import '../../features/friends/presentation/screen/friends_screen.dart';
import '../../features/life_calendar/presentation/cubit/life_calendar_cubit.dart';
import '../../features/life_calendar/presentation/screen/life_calendar_screen.dart';
import '../../features/chat/domain/utils/chat_id.dart';
import '../../features/chat/presentation/cubit/chat_cubit.dart';
import '../../features/chat/presentation/cubit/chat_list_cubit.dart';
import '../../features/chat/presentation/screen/chat_list_screen.dart';
import '../../features/chat/presentation/screen/chat_screen.dart';
import '../../features/main/presentation/screen/main_screen.dart';
import '../../features/milestones/presentation/cubit/milestones_cubit.dart';
import '../../features/milestones/presentation/screen/add_milestone_screen.dart';
import '../../features/milestones/presentation/screen/milestones_screen.dart';
import '../../features/onboarding/presentation/screen/onboarding_screen.dart';
import '../../features/profile/presentation/screen/profile_screen.dart';
import '../../features/search/presentation/cubit/search_cubit.dart';
import '../../features/search/presentation/screen/search_screen.dart';
import '../../features/user_profile/domain/usecase/user_has_firestore_profile_use_case.dart';
import '../../features/user_profile/presentation/cubit/user_profile_cubit.dart';
import '../../features/user_profile/presentation/screen/edit_profile_screen.dart';
import '../../features/user_profile/presentation/screen/other_user_profile_screen.dart';
import '../../features/user_profile/presentation/screen/privacy_settings_screen.dart';
import '../auth/auth_session_notifier.dart';
import '../di/injection.dart';

sealed class AppRouter {
  const AppRouter._();

  static const String initial = '/';
  static const String register = '/register';
  static const String onboarding = '/onboarding';
  static const String dashboard = '/dashboard';
  static const String calendar = '/calendar';
  static const String milestones = '/milestones';
  static const String milestonesAdd = '/milestones/add';
  static const String profile = '/profile';
  static const String profileEdit = '/profile/edit';
  static const String profilePrivacy = '/profile/privacy';
  static const String search = '/search';
  static const String friends = '/friends';
  static const String userProfile = '/user';
  static const String chats = '/chats';
  static const String chatConversation = '/chat';

  static String userProfilePath(String uid) => '$userProfile/$uid';

  static String chatConversationLocation(String myUid, String otherUid, String otherDisplayName) {
    final String chatDocId = buildDeterministicChatId(myUid, otherUid);
    final String q = Uri(queryParameters: <String, String>{'otherUid': otherUid, 'otherName': otherDisplayName}).query;
    return q.isEmpty ? '$chatConversation/$chatDocId' : '$chatConversation/$chatDocId?$q';
  }

  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

  static Future<String?> _redirectGuard(BuildContext context, GoRouterState state) async {
    final LocalSource ls = sl<LocalSource>();
    final bool authed = ls.isUserAuthenticated;
    final String uid = ls.userID;
    final String path = state.uri.path;

    final bool isLogin = path == initial;
    final bool isRegister = path == register;
    final bool isOnboarding = path == onboarding;

    final bool needsAuth =
        isOnboarding ||
        path.startsWith(dashboard) ||
        path.startsWith(calendar) ||
        path.startsWith(milestones) ||
        path.startsWith(profile) ||
        path == chats ||
        path.startsWith('$chatConversation/') ||
        path == search ||
        path == friends ||
        path.startsWith('$userProfile/');

    if (!authed) {
      if (needsAuth) {
        return initial;
      }
      return null;
    }

    final bool hasProfile = await _hasFirestoreProfileForRedirect(uid);
    if (!hasProfile) {
      if (!isOnboarding && path != register) {
        return onboarding;
      }
      return null;
    }

    if (hasProfile && (isLogin || isRegister || isOnboarding)) {
      return dashboard;
    }

    return null;
  }

  /// Firestore during redirect must not throw ([GoRouter] wraps failures as [GoException]).
  /// Retries transient errors; if still failing, assumes profile exists so the user can enter the app offline.
  static Future<bool> _hasFirestoreProfileForRedirect(String uid) async {
    if (uid.isEmpty) {
      return false;
    }
    const int maxAttempts = 3;
    for (var attempt = 0; attempt < maxAttempts; attempt++) {
      try {
        return await sl<UserHasFirestoreProfileUseCase>().call(uid: uid);
      } on Object catch (e) {
        final bool retry = e is FirebaseException && _isTransientFirestoreCode(e.code) && attempt < maxAttempts - 1;
        if (retry) {
          await Future<void>.delayed(Duration(milliseconds: 200 * (attempt + 1)));
          continue;
        }
        return true;
      }
    }
    return true;
  }

  static bool _isTransientFirestoreCode(String code) {
    switch (code) {
      case 'unavailable':
      case 'deadline-exceeded':
      case 'aborted':
      case 'resource-exhausted':
        return true;
      default:
        return false;
    }
  }

  static ShellRoute _authShellRoute() => ShellRoute(
    builder: (BuildContext context, GoRouterState state, Widget child) =>
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>(), child: child),
    routes: [
      GoRoute(path: initial, name: initial, builder: (_, _) => const LoginScreen()),
      GoRoute(path: register, name: register, builder: (_, _) => const RegisterScreen()),
    ],
  );

  static StatefulShellRoute _mainShellRoute() => StatefulShellRoute.indexedStack(
    builder: (BuildContext context, GoRouterState state, StatefulNavigationShell navigationShell) => MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()),
        BlocProvider<DashboardCubit>(create: (_) => sl<DashboardCubit>()),
        BlocProvider<LifeCalendarCubit>(create: (_) => sl<LifeCalendarCubit>()),
        BlocProvider<MilestonesCubit>(create: (_) => sl<MilestonesCubit>()),
        BlocProvider<UserProfileCubit>(create: (_) => sl<UserProfileCubit>()),
        BlocProvider<ChatListCubit>(create: (_) => sl<ChatListCubit>()),
      ],
      child: MainScreen(navigationShell: navigationShell),
    ),
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: dashboard,
            name: dashboard,
            pageBuilder: (_, _) => const NoTransitionPage<void>(child: DashboardScreen()),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: calendar,
            name: calendar,
            pageBuilder: (_, _) => const NoTransitionPage<void>(child: LifeCalendarScreen()),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: milestones,
            name: milestones,
            pageBuilder: (_, _) => const NoTransitionPage<void>(child: MilestonesScreen()),
            routes: [
              GoRoute(
                path: 'add',
                name: 'milestone-add',
                pageBuilder: (BuildContext context, GoRouterState state) =>
                    MaterialPage<void>(key: state.pageKey, child: const AddMilestoneScreen()),
              ),
            ],
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: chats,
            name: chats,
            pageBuilder: (_, _) => const NoTransitionPage<void>(child: ChatListScreen()),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: profile,
            name: profile,
            pageBuilder: (_, _) => const NoTransitionPage<void>(child: ProfileScreen()),
            routes: [
              GoRoute(
                path: 'edit',
                name: 'profile-edit',
                pageBuilder: (BuildContext context, GoRouterState state) =>
                    MaterialPage<void>(key: state.pageKey, child: const EditProfileScreen()),
              ),
              GoRoute(
                path: 'privacy',
                name: 'profile-privacy',
                pageBuilder: (BuildContext context, GoRouterState state) =>
                    MaterialPage<void>(key: state.pageKey, child: const PrivacySettingsScreen()),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    errorBuilder: (BuildContext context, GoRouterState state) =>
        Scaffold(body: Center(child: Text(context.l10n.commonPageNotFound(state.error ?? '')))),
    navigatorKey: rootNavigatorKey,
    refreshListenable: sl<AuthSessionNotifier>(),
    redirect: _redirectGuard,
    initialLocation: initial,
    routes: [
      _authShellRoute(),
      GoRoute(path: onboarding, name: onboarding, builder: (_, _) => const OnboardingScreen()),
      _mainShellRoute(),
      GoRoute(
        path: search,
        name: search,
        pageBuilder: (BuildContext context, GoRouterState state) => MaterialPage<void>(
          key: state.pageKey,
          child: BlocProvider<SearchCubit>(create: (_) => sl<SearchCubit>(), child: const SearchScreen()),
        ),
      ),
      GoRoute(
        path: friends,
        name: friends,
        pageBuilder: (BuildContext context, GoRouterState state) => MaterialPage<void>(
          key: state.pageKey,
          child: BlocProvider<FriendsCubit>(create: (_) => sl<FriendsCubit>(), child: const FriendsScreen()),
        ),
      ),
      GoRoute(
        path: '$chatConversation/:chatId',
        name: 'chat-conversation',
        pageBuilder: (BuildContext context, GoRouterState state) {
          final String chatId = state.pathParameters['chatId'] ?? '';
          final String otherUid = state.uri.queryParameters['otherUid'] ?? '';
          final String otherName = state.uri.queryParameters['otherName'] ?? '';
          return MaterialPage<void>(
            key: state.pageKey,
            child: BlocProvider<ChatCubit>(
              create: (_) => sl<ChatCubit>(),
              child: ChatScreen(chatId: chatId, otherUid: otherUid, otherDisplayName: otherName),
            ),
          );
        },
      ),
      GoRoute(
        path: '$userProfile/:userId',
        name: 'user-profile',
        pageBuilder: (BuildContext context, GoRouterState state) {
          final String userId = state.pathParameters['userId'] ?? '';
          return MaterialPage<void>(
            key: state.pageKey,
            child: OtherUserProfileScreen(userId: userId),
          );
        },
      ),
    ],
  );
}
