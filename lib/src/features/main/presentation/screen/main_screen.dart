import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/di/injection.dart';
import '../../../dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../../life_calendar/presentation/cubit/life_calendar_cubit.dart';
import '../../../user_profile/domain/usecase/hydrate_local_birth_date_use_case.dart';
import '../state/main_screen_state.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends MainScreenState {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_bootstrapShell()));
  }

  Future<void> _bootstrapShell() async {
    if (!mounted) {
      return;
    }
    final String uid = context.localSource.userID;
    if (uid.isEmpty) {
      return;
    }
    if (context.localSource.birthDate == null) {
      try {
        await sl<HydrateLocalBirthDateUseCase>().call(uid: uid);
      } on Object catch (_) {}
    }
    if (!mounted) {
      return;
    }
    await context.read<DashboardCubit>().load();
    if (!mounted) {
      return;
    }
    await context.read<LifeCalendarCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final Color outline = Theme.of(context).colorScheme.outline;
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: widget.navigationShell,
      bottomNavigationBar: Column(
        mainAxisSize: .min,
        children: [
          Divider(height: 1, thickness: 1, color: outline.withValues(alpha: 0.45)),
          DefaultTextStyle.merge(
            maxLines: 1,
            overflow: .ellipsis,
            softWrap: true,
            child: NavigationBar(
              selectedIndex: widget.navigationShell.currentIndex,
              onDestinationSelected: onDestinationSelected,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.dashboard_customize_outlined),
                  selectedIcon: const Icon(Icons.dashboard_customize),
                  label: context.l10n.shellNavDashboard,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.calendar_view_week_outlined),
                  selectedIcon: const Icon(Icons.calendar_view_week),
                  label: context.l10n.shellNavCalendar,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.flag_outlined),
                  selectedIcon: const Icon(Icons.flag),
                  label: context.l10n.shellNavMilestones,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.chat_bubble_outline_rounded),
                  selectedIcon: const Icon(Icons.chat_bubble_rounded),
                  label: context.l10n.shellNavChats,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.person_outline),
                  selectedIcon: const Icon(Icons.person),
                  label: context.l10n.shellNavProfile,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
