import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../dashboard/domain/entities/life_stats_entity.dart';
import '../../../dashboard/presentation/widget/age_counter_widget.dart';
import '../../../dashboard/presentation/widget/life_progress_widget.dart';
import '../../../dashboard/presentation/widget/stat_card_widget.dart';

/// Life-in-numbers content for a friend's profile (header and tabs live in [OtherUserFriendProfileBody]).
final class OtherUserFriendDashboardScrollView extends StatelessWidget {
  const OtherUserFriendDashboardScrollView({required this.lifeStats, required this.numberFormat, super.key});

  final LifeStatsEntity? lifeStats;
  final NumberFormat numberFormat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        if (lifeStats != null) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const .fromLTRB(20, 8, 20, 16),
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  Text(l10n.dashboardLifeInNumbers, style: context.textTheme.sfProDisplayW900s32),
                  const SizedBox(height: 20),
                  AgeCounterWidget(stats: lifeStats!, headline: l10n.friendTheirLifeHero),
                  const SizedBox(height: 24),
                  LifeProgressWidget(progressPercent: lifeStats!.lifeProgressPercent),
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
                  valueText: lifeStats!.totalDaysPrecise.toStringAsFixed(2),
                  icon: Icons.wb_sunny_outlined,
                  accentColor: context.color.accentAmber,
                ),
                StatCardWidget(
                  label: l10n.dashboardStatWeeksLived,
                  valueText: lifeStats!.totalWeeksPrecise.toStringAsFixed(3),
                  icon: Icons.grid_on_outlined,
                  accentColor: context.color.primary,
                ),
                StatCardWidget(
                  label: l10n.dashboardStatSleepYearsApprox,
                  valueText: lifeStats!.estimatedSleepYears.toStringAsFixed(1),
                  icon: Icons.bedtime_outlined,
                  accentColor: context.color.accentGreen,
                ),
                StatCardWidget(
                  label: l10n.dashboardStatHeartbeatsApprox,
                  valueText: numberFormat.format(lifeStats!.estimatedHeartbeatsPrecise.floor()),
                  icon: Icons.favorite_outline,
                  accentColor: context.color.accentRed,
                ),
                StatCardWidget(
                  label: l10n.dashboardStatBreathsApprox,
                  valueText: numberFormat.format(lifeStats!.estimatedBreathsPrecise.floor()),
                  icon: Icons.air,
                  accentColor: context.color.primary,
                ),
                StatCardWidget(
                  label: l10n.dashboardStatLifeProgressPercent,
                  valueText: '${lifeStats!.lifeProgressPercent.toStringAsFixed(3)}%',
                  icon: Icons.auto_graph_outlined,
                  accentColor: context.color.accentAmber,
                ),
              ]),
            ),
          ),
        ],
        if (lifeStats == null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const .symmetric(horizontal: 20, vertical: 12),
              child: Text(l10n.lifeMetricsUnavailable, style: context.textTheme.interW400s14Grey500),
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 48)),
      ],
    );
  }
}
