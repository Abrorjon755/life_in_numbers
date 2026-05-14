import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';
import '../../domain/entities/milestone_entity.dart';
import 'milestone_card_widget.dart';

typedef YearGroup = ({int year, List<MilestoneEntity> items});

final class MilestoneTimelineWidget extends StatelessWidget {
  const MilestoneTimelineWidget({
    required this.groups,
    required this.bottomContentPadding,
    required this.timelineTitle,
    required this.timelineSubtitle,
    required this.emptyBodyHint,
    required this.emptyPrimaryLabel,
    this.onDelete,
    this.headerDetail,
    this.onEmptyPrimaryAction,
    super.key,
  });

  final List<YearGroup> groups;
  final double bottomContentPadding;
  final String timelineTitle;
  final String timelineSubtitle;
  final String emptyBodyHint;
  final void Function(MilestoneEntity m)? onDelete;

  /// Optional second line below [timelineSubtitle], e.g. counts (own timeline only).
  final String? headerDetail;

  final VoidCallback? onEmptyPrimaryAction;
  final String emptyPrimaryLabel;

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty) {
      return CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        slivers: [
          SliverPadding(
            padding: const .fromLTRB(20, 12, 20, 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(timelineTitle, style: context.textTheme.sfProDisplayW900s32),
                  const SizedBox(height: 8),
                  Text(timelineSubtitle, style: context.textTheme.interW400s14Grey500.copyWith(height: 1.4)),
                ],
              ),
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: .fromLTRB(24, 0, 24, bottomContentPadding),
              child: Column(
                mainAxisAlignment: .center,
                crossAxisAlignment: .stretch,
                children: [
                  Icon(Icons.flag_outlined, size: 64, color: context.color.grey300),
                  const SizedBox(height: 20),
                  Text(
                    context.l10n.milestonesEmptyTitle,
                    textAlign: .center,
                    style: context.textTheme.sfProDisplayW700s20.copyWith(fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    emptyBodyHint,
                    textAlign: .center,
                    style: context.textTheme.interW400s14Grey500.copyWith(height: 1.45),
                  ),
                  if (onEmptyPrimaryAction != null) ...[
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: onEmptyPrimaryAction,
                      icon: Icon(Icons.add_rounded, color: context.color.white),
                      label: Text(emptyPrimaryLabel, style: context.textTheme.interW600s14White),
                      style: FilledButton.styleFrom(
                        backgroundColor: context.color.primary,
                        padding: const .symmetric(horizontal: 20, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: .circular(16)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      );
    }

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      slivers: [
        SliverPadding(
          padding: const .fromLTRB(20, 12, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(timelineTitle, style: context.textTheme.sfProDisplayW900s32),
                const SizedBox(height: 8),
                Text(timelineSubtitle, style: context.textTheme.interW400s14Grey500.copyWith(height: 1.4)),
                if (headerDetail != null && headerDetail!.trim().isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(headerDetail!, style: context.textTheme.interW400s12Grey500),
                ],
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: .fromLTRB(20, 0, 20, bottomContentPadding),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((BuildContext context, int sectionIndex) {
              final YearGroup g = groups[sectionIndex];
              return Column(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: .only(bottom: 12, top: sectionIndex == 0 ? 0 : 24),
                    child: Row(
                      children: [
                        Text('${g.year}', style: context.textTheme.sfProDisplayW700s20),
                        const SizedBox(width: 10),
                        Text(
                          '· ${context.l10n.milestonesYearMomentsLine(g.items.length.toDouble())}',
                          style: context.textTheme.interW400s12Grey500,
                        ),
                      ],
                    ),
                  ),
                  ...g.items.map(
                    (MilestoneEntity m) => Padding(
                      padding: const .only(bottom: 12),
                      child: MilestoneCardWidget(milestone: m, onDelete: onDelete == null ? null : () => onDelete!(m)),
                    ),
                  ),
                ],
              );
            }, childCount: groups.length),
          ),
        ),
      ],
    );
  }
}

List<YearGroup> groupMilestonesByYear(List<MilestoneEntity> items) {
  final Map<int, List<MilestoneEntity>> byYear = <int, List<MilestoneEntity>>{};
  for (final MilestoneEntity m in items) {
    final int y = m.date.year;
    byYear.putIfAbsent(y, () => <MilestoneEntity>[]).add(m);
  }
  final List<int> years = byYear.keys.toList()..sort((int a, int b) => b.compareTo(a));
  return years.map((int y) {
    final List<MilestoneEntity> list = List<MilestoneEntity>.from(byYear[y]!)
      ..sort((MilestoneEntity a, MilestoneEntity b) => b.date.compareTo(a.date));
    return (year: y, items: list);
  }).toList();
}
