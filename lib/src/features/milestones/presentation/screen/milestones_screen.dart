import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/router/routes.dart';
import '../../domain/entities/milestone_entity.dart';
import '../cubit/milestones_cubit.dart';
import '../cubit/milestones_cubit_state.dart';
import '../state/milestones_screen_state.dart';
import '../widget/milestone_timeline_widget.dart';

class MilestonesScreen extends StatefulWidget {
  const MilestonesScreen({super.key});

  @override
  State<MilestonesScreen> createState() => _MilestonesScreenState();
}

class _MilestonesScreenState extends MilestonesScreenState {
  String? _headerDetail(BuildContext context, List<MilestoneEntity> items, List<YearGroup> groups) {
    if (items.isEmpty) {
      return null;
    }
    final int n = items.length;
    final int y = groups.length;
    final l10n = context.l10n;
    return '${l10n.milestoneSummaryMilestonesPart(n.toDouble())}'
        '${l10n.milestoneSummarySeparator}'
        '${l10n.milestoneSummaryYearsPart(y.toDouble())}';
  }

  Future<void> _confirmDelete(BuildContext context, MilestoneEntity m) async {
    final l10n = context.l10n;
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        backgroundColor: context.color.cardSurface,
        title: Text(l10n.milestonesRemoveTitle, style: context.textTheme.sfProDisplayW700s20.copyWith(fontSize: 18)),
        content: Text(
          l10n.milestonesRemoveBody(m.title),
          style: context.textTheme.interW400s14Grey500.copyWith(height: 1.35),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              l10n.commonCancel,
              style: context.textTheme.interW600s14.copyWith(color: context.color.grey950),
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: context.color.error),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.milestonesRemoveConfirm, style: context.textTheme.interW600s14White),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<MilestonesCubit>().delete(m.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.paddingOf(context).bottom;
    final double fabClearance = bottomInset + kBottomNavigationBarHeight + 32;

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: SafeArea(
        bottom: false,
        child: BlocConsumer<MilestonesCubit, MilestonesCubitState>(
          listenWhen: (MilestonesCubitState previous, MilestonesCubitState current) =>
              (previous.status != current.status || previous.errorMessage != current.errorMessage) &&
              current.status.isError &&
              current.errorMessage != null &&
              current.errorMessage!.isNotEmpty,
          listener: (BuildContext context, MilestonesCubitState state) {
            context.showErrorSnackBar(state.errorMessage!);
          },
          builder: (BuildContext context, MilestonesCubitState state) {
            final l10n = context.l10n;
            if (state.status.isLoading && state.items.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            final bool failedInitialLoad = state.status.isError && state.action == .load && state.items.isEmpty;
            if (failedInitialLoad) {
              return Padding(
                padding: const .symmetric(horizontal: 28),
                child: Column(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .stretch,
                  children: [
                    Icon(Icons.cloud_off_outlined, size: 56, color: context.color.grey400),
                    const SizedBox(height: 18),
                    Text(
                      l10n.milestonesLoadFailedTitle,
                      textAlign: .center,
                      style: context.textTheme.sfProDisplayW700s20.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.errorMessage ?? l10n.commonSomethingWrong,
                      textAlign: .center,
                      style: context.textTheme.interW400s14Grey500.copyWith(height: 1.35),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => context.read<MilestonesCubit>().load(),
                      child: Text(l10n.commonRetry, style: context.textTheme.interW600s14White),
                    ),
                  ],
                ),
              );
            }

            final List<YearGroup> groups = groupMilestonesByYear(state.items);
            final MilestonesCubit cubit = context.read<MilestonesCubit>();

            return RefreshIndicator(
              color: context.color.primary,
              onRefresh: () => cubit.load(),
              edgeOffset: 12,
              child: MilestoneTimelineWidget(
                groups: groups,
                bottomContentPadding: fabClearance,
                timelineTitle: l10n.milestonesTimelineTitle,
                timelineSubtitle: l10n.milestonesTimelineSubtitle,
                emptyBodyHint: l10n.milestonesEmptyBodyHint,
                headerDetail: _headerDetail(context, state.items, groups),
                onEmptyPrimaryAction: () => context.push(AppRouter.milestonesAdd),
                emptyPrimaryLabel: l10n.milestonesEmptyPrimary,
                onDelete: (MilestoneEntity m) => _confirmDelete(context, m),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: context.color.primary,
        elevation: 2,
        onPressed: () => context.push(AppRouter.milestonesAdd),
        icon: Icon(Icons.add_rounded, color: context.color.white),
        label: Text(context.l10n.milestonesFabAdd, style: context.textTheme.interW600s14White),
      ),
    );
  }
}
