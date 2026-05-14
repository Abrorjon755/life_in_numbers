import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../cubit/dashboard_cubit.dart';
import '../cubit/dashboard_cubit_state.dart';
import '../state/dashboard_screen_state.dart';
import '../widget/age_counter_widget.dart';
import '../widget/life_progress_widget.dart';
import '../widget/stat_card_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends DashboardScreenState {
  Future<void> _onRefresh() async {
    await context.read<DashboardCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final nf = NumberFormat.decimalPattern(context.locale.toString());

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: BlocConsumer<DashboardCubit, DashboardCubitState>(
        listenWhen: (DashboardCubitState previous, DashboardCubitState current) =>
            previous.status != current.status && current.status.isError,
        listener: (BuildContext context, DashboardCubitState state) {
          if (state.errorMessage != null) {
            context.showErrorSnackBar(state.errorMessage!);
          }
        },
        builder: (BuildContext context, DashboardCubitState state) {
          final l10n = context.l10n;
          final bool awaitingBootstrap =
              state.stats == null && state.errorMessage == null && (state.status.isInitial || state.status.isLoading);
          if (awaitingBootstrap) {
            return const Center(child: CircularProgressIndicator());
          }
          final stats = state.stats;
          if (stats == null) {
            return Center(
              child: Text(state.errorMessage ?? l10n.dashboardNoData, style: context.textTheme.interW400s16),
            );
          }

          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const .fromLTRB(20, 56, 20, 16),
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisSize: .min,
                      children: [
                        Text(l10n.dashboardLifeInNumbers, style: context.textTheme.sfProDisplayW900s32),
                        const SizedBox(height: 20),
                        AgeCounterWidget(stats: stats, headline: l10n.dashboardYourLifeHeadline),
                        const SizedBox(height: 24),
                        LifeProgressWidget(progressPercent: stats.lifeProgressPercent),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const .symmetric(horizontal: 20),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.05,
                    ),
                    delegate: SliverChildListDelegate.fixed([
                      StatCardWidget(
                        label: l10n.dashboardStatDaysLived,
                        valueText: stats.totalDaysPrecise.toStringAsFixed(2),
                        icon: Icons.wb_sunny_outlined,
                        accentColor: context.color.accentAmber,
                      ),
                      StatCardWidget(
                        label: l10n.dashboardStatWeeksLived,
                        valueText: stats.totalWeeksPrecise.toStringAsFixed(3),
                        icon: Icons.grid_on_outlined,
                        accentColor: context.color.primary,
                      ),
                      StatCardWidget(
                        label: l10n.dashboardStatSleepYearsApprox,
                        valueText: stats.estimatedSleepYears.toStringAsFixed(1),
                        icon: Icons.bedtime_outlined,
                        accentColor: context.color.accentGreen,
                      ),
                      StatCardWidget(
                        label: l10n.dashboardStatHeartbeatsApprox,
                        valueText: nf.format(stats.estimatedHeartbeatsPrecise.floor()),
                        icon: Icons.favorite_outline,
                        accentColor: context.color.accentRed,
                      ),
                      StatCardWidget(
                        label: l10n.dashboardStatBreathsApprox,
                        valueText: nf.format(stats.estimatedBreathsPrecise.floor()),
                        icon: Icons.air,
                        accentColor: context.color.primary,
                      ),
                      StatCardWidget(
                        label: l10n.dashboardStatLifeProgressPercent,
                        valueText: '${stats.lifeProgressPercent.toStringAsFixed(3)}%',
                        icon: Icons.auto_graph_outlined,
                        accentColor: context.color.accentAmber,
                      ),
                    ]),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          );
        },
      ),
    );
  }
}
