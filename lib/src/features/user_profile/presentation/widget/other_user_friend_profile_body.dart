import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../dashboard/domain/entities/life_stats_entity.dart';
import '../../../milestones/presentation/widget/milestone_timeline_widget.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../cubit/friend_profile_milestones_cubit.dart';
import '../cubit/friend_profile_milestones_cubit_state.dart';
import 'other_user_friend_dashboard_body.dart';

enum _FriendProfileTab { dashboard, milestones }

final class OtherUserFriendProfileBody extends StatefulWidget {
  const OtherUserFriendProfileBody({
    required this.friendUserId,
    required this.profile,
    required this.lifeStats,
    required this.numberFormat,
    required this.onRefreshDashboard,
    super.key,
  });

  final String friendUserId;
  final UserProfileEntity profile;
  final LifeStatsEntity? lifeStats;
  final NumberFormat numberFormat;
  final Future<void> Function() onRefreshDashboard;

  @override
  State<OtherUserFriendProfileBody> createState() => _OtherUserFriendProfileBodyState();
}

class _OtherUserFriendProfileBodyState extends State<OtherUserFriendProfileBody> {
  _FriendProfileTab _selectedTab = .dashboard;
  bool _milestonesLoadRequested = false;

  Future<void> _refreshMilestones() async =>
      context.read<FriendProfileMilestonesCubit>().load(userId: widget.friendUserId);

  void _selectTab(_FriendProfileTab tab) {
    if (tab == .milestones && !widget.profile.privacy.showMilestones) {
      return;
    }
    if (tab == _selectedTab) {
      return;
    }
    setState(() => _selectedTab = tab);
    if (tab == .milestones && widget.profile.privacy.showMilestones && !_milestonesLoadRequested) {
      _milestonesLoadRequested = true;
      unawaited(context.read<FriendProfileMilestonesCubit>().load(userId: widget.friendUserId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasPhoto = widget.profile.photoUrl != null && widget.profile.photoUrl!.trim().isNotEmpty;
    final bool milestonesEnabled = widget.profile.privacy.showMilestones;

    return BlocListener<FriendProfileMilestonesCubit, FriendProfileMilestonesState>(
      listenWhen: (FriendProfileMilestonesState p, FriendProfileMilestonesState c) =>
          p.status != c.status && c.status.isError && c.errorMessage != null,
      listener: (BuildContext context, FriendProfileMilestonesState s) {
        context.showErrorSnackBar(s.errorMessage ?? context.l10n.commonErrorGeneric);
      },
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Padding(
            padding: const .fromLTRB(20, 16, 20, 8),
            child: Row(
              crossAxisAlignment: .start,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: context.color.cardSurface,
                  backgroundImage: hasPhoto ? NetworkImage(widget.profile.photoUrl!.trim()) : null,
                  child: hasPhoto ? null : Icon(Icons.person_outline_rounded, size: 40, color: context.color.grey500),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(widget.profile.displayName, style: context.textTheme.sfProDisplayW900s30),
                      const SizedBox(height: 6),
                      Text(
                        '@${widget.profile.username}',
                        style: context.textTheme.interW600s14.copyWith(color: context.color.primary),
                      ),
                      if (widget.profile.bio != null && widget.profile.bio!.trim().isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(widget.profile.bio!.trim(), style: context.textTheme.interW400s14),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const .symmetric(horizontal: 20, vertical: 8),
            child: _TelegramProfileTabSwitcher(
              selected: _selectedTab,
              milestonesEnabled: milestonesEnabled,
              onSelected: _selectTab,
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: _selectedTab == .dashboard ? 0 : 1,
              children: [
                RefreshIndicator(
                  onRefresh: widget.onRefreshDashboard,
                  child: OtherUserFriendDashboardScrollView(
                    lifeStats: widget.lifeStats,
                    numberFormat: widget.numberFormat,
                  ),
                ),
                RefreshIndicator(
                  onRefresh: _refreshMilestones,
                  child: BlocBuilder<FriendProfileMilestonesCubit, FriendProfileMilestonesState>(
                    builder: (BuildContext context, FriendProfileMilestonesState ms) {
                      if (!milestonesEnabled) {
                        return ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const .symmetric(horizontal: 20, vertical: 24),
                          children: [
                            Text(
                              context.l10n.friendMilestonesPrivate,
                              style: context.textTheme.interW400s14Grey500,
                              textAlign: .center,
                            ),
                          ],
                        );
                      }
                      if (ms.status.isLoading && ms.items.isEmpty) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final List<YearGroup> groups = groupMilestonesByYear(ms.items);
                      return MilestoneTimelineWidget(
                        groups: groups,
                        bottomContentPadding: 48,
                        timelineTitle: context.l10n.friendMilestonesTitle,
                        timelineSubtitle: context.l10n.friendMilestonesSubtitle,
                        emptyBodyHint: context.l10n.friendNoMilestonesYet,
                        emptyPrimaryLabel: context.l10n.milestonesEmptyPrimary,
                        onDelete: null,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final class _TelegramProfileTabSwitcher extends StatelessWidget {
  const _TelegramProfileTabSwitcher({
    required this.selected,
    required this.milestonesEnabled,
    required this.onSelected,
  });

  final _FriendProfileTab selected;
  final bool milestonesEnabled;
  final void Function(_FriendProfileTab tab) onSelected;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(color: context.color.cardSurfaceSecondary, borderRadius: .circular(22)),
    child: Padding(
      padding: const .all(3),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _TelegramTabCell(
              label: context.l10n.friendDashboardTitle,
              selected: selected == .dashboard,
              enabled: true,
              onTap: () => onSelected(.dashboard),
            ),
          ),
          Expanded(
            child: _TelegramTabCell(
              label: context.l10n.friendMilestonesTitle,
              selected: selected == .milestones,
              enabled: milestonesEnabled,
              onTap: () => onSelected(.milestones),
            ),
          ),
        ],
      ),
    ),
  );
}

final class _TelegramTabCell extends StatelessWidget {
  const _TelegramTabCell({required this.label, required this.selected, required this.enabled, required this.onTap});

  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isLight = theme.brightness == .light;
    final BoxShadow? pillShadow = selected
        ? BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: isLight ? .28 : .45),
            offset: const Offset(0, 3),
            blurRadius: isLight ? 12 : 16,
          )
        : null;

    return Material(
      color: context.color.transparent,
      child: InkWell(
        borderRadius: .circular(17),
        onTap: enabled ? onTap : null,
        splashColor: enabled
            ? (selected ? context.color.white.withValues(alpha: .22) : theme.colorScheme.primary.withValues(alpha: .14))
            : context.color.transparent,
        highlightColor: context.color.transparent,
        hoverColor: context.color.transparent,
        focusColor: context.color.transparent,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.center,
          padding: const .symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected ? context.color.primary : context.color.transparent,
            borderRadius: .circular(17),
            boxShadow: pillShadow != null ? <BoxShadow>[pillShadow] : null,
          ),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            style: selected
                ? context.textTheme.interW600s14White
                : enabled
                ? context.textTheme.interW500s14Grey500
                : context.textTheme.interW500s14Grey500.copyWith(color: context.color.grey400.withValues(alpha: .55)),
            child: Text(label, maxLines: 1, overflow: .ellipsis),
          ),
        ),
      ),
    );
  }
}
