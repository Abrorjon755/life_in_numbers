import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/router/routes.dart';
import '../../domain/entities/friend_entities.dart';
import '../cubit/friends_cubit.dart';
import '../cubit/friends_cubit_state.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final String uid = context.localSource.userID;
      if (uid.isNotEmpty) {
        context.read<FriendsCubit>().load(uid);
      }
    });
  }

  Future<void> _refresh(FriendsCubit cubit) async {
    final String uid = context.localSource.userID;
    if (uid.isNotEmpty) {
      await cubit.load(uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: context.color.scaffoldBackground,
        appBar: AppBar(
          backgroundColor: context.color.scaffoldBackground,
          title: Text(l10n.friendsTitle, style: context.textTheme.sfProDisplayW700s20),
          centerTitle: false,
          actions: [
            IconButton(
              tooltip: l10n.friendsFindPeopleTooltip,
              icon: Icon(Icons.person_search_rounded, color: context.color.grey950),
              onPressed: () => context.push(AppRouter.search),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const .fromHeight(48),
            child: Align(
              alignment: Alignment.centerLeft,
              child: BlocBuilder<FriendsCubit, FriendsCubitState>(
                builder: (BuildContext context, FriendsCubitState s) {
                  final ThemeData td = Theme.of(context);
                  return TabBar(
                    isScrollable: true,
                    tabAlignment: .start,
                    padding: const .symmetric(horizontal: 8),
                    labelColor: td.colorScheme.primary,
                    unselectedLabelColor: context.color.grey500,
                    labelStyle: context.textTheme.interW600s14,
                    unselectedLabelStyle: context.textTheme.interW500s14Grey500,
                    indicatorColor: td.colorScheme.primary,
                    indicatorWeight: 2.5,
                    tabs: [
                      Tab(
                        text: s.incomingRequests.isEmpty
                            ? l10n.friendsTabRequests
                            : l10n.friendsTabRequestsWithCount(s.incomingRequests.length.toDouble()),
                      ),
                      Tab(text: l10n.friendsTabYourFriendsCount(s.friends.length.toDouble())),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        body: BlocConsumer<FriendsCubit, FriendsCubitState>(
          listenWhen: (FriendsCubitState p, FriendsCubitState c) =>
              (p.status != c.status || p.errorMessage != c.errorMessage) &&
              c.status.isError &&
              c.errorMessage != null &&
              c.errorMessage!.isNotEmpty,
          listener: (BuildContext context, FriendsCubitState s) {
            context.showErrorSnackBar(s.errorMessage!);
          },
          builder: (BuildContext context, FriendsCubitState s) {
            if (s.status.isLoading && s.friends.isEmpty && s.incomingRequests.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            final bool failedInitialLoad =
                s.status.isError && s.action == .load && s.friends.isEmpty && s.incomingRequests.isEmpty;
            if (failedInitialLoad) {
              return _LoadErrorPane(
                message: s.errorMessage ?? l10n.commonSomethingWrong,
                onRetry: () {
                  final String uid = context.localSource.userID;
                  if (uid.isNotEmpty) {
                    context.read<FriendsCubit>().load(uid);
                  }
                },
              );
            }
            final FriendsCubit cubit = context.read<FriendsCubit>();
            return TabBarView(
              physics: const BouncingScrollPhysics(),
              children: [
                RefreshIndicator(
                  onRefresh: () => _refresh(cubit),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                    slivers: [
                      ..._requestsSlivers(context, s, cubit),
                      SliverToBoxAdapter(child: SizedBox(height: 24 + MediaQuery.paddingOf(context).bottom)),
                    ],
                  ),
                ),
                RefreshIndicator(
                  onRefresh: () => _refresh(cubit),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                    slivers: [
                      ..._friendsSlivers(context, s),
                      SliverToBoxAdapter(child: SizedBox(height: 24 + MediaQuery.paddingOf(context).bottom)),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Iterable<Widget> _requestsSlivers(BuildContext context, FriendsCubitState s, FriendsCubit cubit) {
    final String uid = context.localSource.userID;
    if (s.incomingRequests.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const .symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .stretch,
              children: [
                Icon(Icons.notifications_none_rounded, size: 56, color: context.color.grey300),
                const SizedBox(height: 16),
                Text(
                  context.l10n.friendsCaughtUpTitle,
                  textAlign: .center,
                  style: context.textTheme.sfProDisplayW700s20.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  context.l10n.friendsCaughtUpBody,
                  textAlign: .center,
                  style: context.textTheme.interW400s14Grey500.copyWith(height: 1.35),
                ),
              ],
            ),
          ),
        ),
      ];
    }
    return <Widget>[
      SliverPadding(
        padding: const .fromLTRB(16, 12, 16, 8),
        sliver: SliverList.separated(
          itemCount: s.incomingRequests.length,
          separatorBuilder: (BuildContext context, int _) => const SizedBox(height: 10),
          itemBuilder: (BuildContext context, int i) =>
              _FriendRequestTile(entity: s.incomingRequests[i], viewerUid: uid),
        ),
      ),
    ];
  }

  Iterable<Widget> _friendsSlivers(BuildContext context, FriendsCubitState s) {
    final List<FriendEntity> sorted = List<FriendEntity>.from(s.friends)
      ..sort((FriendEntity a, FriendEntity b) {
        final String an = (a.displayName ?? '').toLowerCase();
        final String bn = (b.displayName ?? '').toLowerCase();
        final int cmp = an.compareTo(bn);
        if (cmp != 0) return cmp;
        return a.friendUserId.compareTo(b.friendUserId);
      });
    if (sorted.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const .symmetric(horizontal: 28),
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .stretch,
              children: [
                Icon(Icons.people_outline_rounded, size: 56, color: context.color.grey300),
                const SizedBox(height: 16),
                Text(
                  context.l10n.friendsNoFriendsYetTitle,
                  textAlign: .center,
                  style: context.textTheme.sfProDisplayW700s20.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  context.l10n.friendsNoFriendsBody,
                  textAlign: .center,
                  style: context.textTheme.interW400s14Grey500.copyWith(height: 1.35),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => context.push(AppRouter.search),
                  style: FilledButton.styleFrom(backgroundColor: context.color.primary),
                  icon: Icon(Icons.person_search_rounded, color: context.color.white),
                  label: Text(context.l10n.friendsFindPeopleCta, style: context.textTheme.interW600s14White),
                ),
              ],
            ),
          ),
        ),
      ];
    }
    final Locale localeObj = Localizations.localeOf(context);
    final String localeTag =
        '${localeObj.languageCode}${localeObj.countryCode != null ? '_${localeObj.countryCode}' : ''}';
    final DateFormat dateFmt = .yMMMd(localeTag);

    return <Widget>[
      SliverPadding(
        padding: const .fromLTRB(16, 12, 16, 8),
        sliver: SliverList.separated(
          itemCount: sorted.length,
          separatorBuilder: (BuildContext context, int _) =>
              Divider(height: 1, thickness: 1, color: context.color.grey300),
          itemBuilder: (BuildContext context, int i) => _FriendListTile(entity: sorted[i], dateFmt: dateFmt),
        ),
      ),
    ];
  }
}

final class _LoadErrorPane extends StatelessWidget {
  const _LoadErrorPane({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .symmetric(horizontal: 24),
    child: Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .stretch,
      children: [
        Icon(Icons.wifi_off_rounded, size: 56, color: context.color.grey400),
        const SizedBox(height: 16),
        Text(
          context.l10n.friendsCouldNotLoad,
          textAlign: .center,
          style: context.textTheme.sfProDisplayW700s20.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 8),
        Text(message, textAlign: .center, style: context.textTheme.interW400s14Grey500.copyWith(height: 1.35)),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: onRetry,
          child: Text(context.l10n.commonRetry, style: context.textTheme.interW600s14White),
        ),
      ],
    ),
  );
}

String _initials(String displayLabel, String fallbackId) {
  final String trimmed = displayLabel.trim();
  final String seed = trimmed.isEmpty ? fallbackId : trimmed;

  final List<String> parts = seed.trim().split(RegExp(r'\s+')).where((String p) => p.isNotEmpty).toList();
  String glyph(String word) => word.isEmpty ? '' : String.fromCharCode(word.runes.first).toUpperCase();

  if (parts.length >= 2) {
    return '${glyph(parts[0])}${glyph(parts[1])}'.toUpperCase();
  }
  final List<int> runes = seed.runes.toList();
  if (runes.isEmpty) {
    return '?';
  }
  if (runes.length >= 2) {
    return String.fromCharCodes(<int>[runes.first, runes[1]]).toUpperCase();
  }
  return String.fromCharCode(runes.first).toUpperCase();
}

final class _FriendRequestTile extends StatelessWidget {
  const _FriendRequestTile({required this.entity, required this.viewerUid});

  final FriendRequestEntity entity;
  final String viewerUid;

  @override
  Widget build(BuildContext context) {
    final String fromLine = switch (entity.senderDisplayName?.trim()) {
      final String name? when name.isNotEmpty => name,
      _ => context.l10n.friendRequestStubTitle,
    };
    final bool senderNameMissing = (entity.senderDisplayName?.trim() ?? '').isEmpty;
    final String seedName = senderNameMissing ? '' : fromLine;
    final String initials = _initials(seedName, entity.senderId);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.color.cardSurface,
        borderRadius: .circular(16),
        border: Border.all(color: context.color.grey300.withValues(alpha: .85)),
      ),
      child: Material(
        color: context.color.transparent,
        child: InkWell(
          borderRadius: .circular(16),
          onTap: () => context.push(AppRouter.userProfilePath(entity.senderId)),
          child: Padding(
            padding: const .fromLTRB(14, 12, 12, 12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  crossAxisAlignment: .start,
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: context.color.grey60,
                      child: Text(
                        initials.length <= 2 ? initials : initials.substring(0, 2),
                        style: context.textTheme.interW600s14.copyWith(color: context.color.grey950),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(fromLine, style: context.textTheme.interW600s14),
                          const SizedBox(height: 4),
                          Text(context.l10n.friendRequestWantsConnect, style: context.textTheme.interW400s12Grey500),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                BlocSelector<FriendsCubit, FriendsCubitState, bool>(
                  selector: (FriendsCubitState s) => s.status.isLoading && s.action == .respond,
                  builder: (BuildContext context, bool busy) => Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: viewerUid.isEmpty || busy
                              ? null
                              : () => context.read<FriendsCubit>().reject(entity.requestId, viewerUid),
                          child: Text(
                            context.l10n.friendsDecline,
                            style: context.textTheme.interW600s14.copyWith(color: context.color.grey950),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton(
                          onPressed: viewerUid.isEmpty || busy
                              ? null
                              : () => context.read<FriendsCubit>().accept(entity.requestId, viewerUid),
                          style: FilledButton.styleFrom(backgroundColor: context.color.primary),
                          child: Text(context.l10n.friendsAccept, style: context.textTheme.interW600s14White),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final class _FriendListTile extends StatelessWidget {
  const _FriendListTile({required this.entity, required this.dateFmt});

  final FriendEntity entity;
  final DateFormat dateFmt;

  @override
  Widget build(BuildContext context) {
    final String title = switch (entity.displayName?.trim()) {
      final String name when name.isNotEmpty => name,
      _ => 'Friend',
    };
    final String initials = _initials(entity.displayName?.trim() ?? '', entity.friendUserId);
    final String shortInitials = initials.length <= 2 ? initials : initials.substring(0, 2);

    final String subtitle = 'Friends since ${dateFmt.format(entity.createdAt)}';

    return ListTile(
      contentPadding: const .symmetric(vertical: 6, horizontal: 4),
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: context.color.grey60,
        child: Text(
          shortInitials.isEmpty ? 'F' : shortInitials,
          style: context.textTheme.interW600s14.copyWith(color: context.color.grey950),
        ),
      ),
      title: Text(title, style: context.textTheme.interW600s14),
      subtitle: Text(subtitle, style: context.textTheme.interW400s12Grey500, maxLines: 1, overflow: .ellipsis),
      trailing: Row(
        mainAxisSize: .min,
        children: [
          IconButton(
            tooltip: context.l10n.friendsOpenChatTooltip,
            icon: Icon(Icons.chat_bubble_outline_rounded, color: context.color.primary),
            onPressed: () {
              final String me = context.localSource.userID;
              if (me.isEmpty) {
                return;
              }
              context.push(AppRouter.chatConversationLocation(me, entity.friendUserId, title));
            },
          ),
          Icon(Icons.chevron_right_rounded, color: context.color.grey400),
        ],
      ),
      onTap: () => context.push(AppRouter.userProfilePath(entity.friendUserId)),
    );
  }
}
