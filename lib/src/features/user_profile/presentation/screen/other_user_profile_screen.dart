import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/routes.dart';
import '../../../dashboard/domain/entities/life_stats_entity.dart';
import '../../../dashboard/domain/usecase/calculate_life_stats_use_case.dart';
import '../../../friends/domain/usecase/is_friend_use_case.dart';
import '../../../friends/domain/usecase/send_friend_request_use_case.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/usecase/get_user_profile_use_case.dart';
import '../cubit/friend_profile_milestones_cubit.dart';
import '../widget/other_user_friend_profile_body.dart';

class OtherUserProfileScreen extends StatefulWidget {
  const OtherUserProfileScreen({required this.userId, super.key});

  final String userId;

  @override
  State<OtherUserProfileScreen> createState() => _OtherUserProfileScreenState();
}

class _OtherUserProfileScreenState extends State<OtherUserProfileScreen> {
  Timer? _friendLifeTicker;

  UserProfileEntity? _profile;
  bool? _isFriend;
  LifeStatsEntity? _lifeStats;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _load();
    });
  }

  @override
  void dispose() {
    _friendLifeTicker?.cancel();
    super.dispose();
  }

  void _configureFriendLifeTicker({required UserProfileEntity? profile, required bool isFriend}) {
    _friendLifeTicker?.cancel();
    _friendLifeTicker = null;
    if (profile == null || !isFriend) {
      return;
    }
    _friendLifeTicker = Timer.periodic(const Duration(milliseconds: 100), (_) => _tickFriendLifeStats());
  }

  Future<void> _tickFriendLifeStats() async {
    if (!mounted) {
      return;
    }
    final UserProfileEntity? profile = _profile;
    if (profile == null || _isFriend != true) {
      return;
    }
    if (_lifeStats == null && _loading) {
      return;
    }
    try {
      final LifeStatsEntity stats = await sl<CalculateLifeStatsUseCase>().callForBirthDate(
        birthDate: profile.birthDate,
      );
      if (!mounted || _isFriend != true) {
        return;
      }
      setState(() => _lifeStats = stats);
    } on Object catch (_) {
      // keep previous stats; same idea as DashboardCubit._tick on transient failures
    }
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent && mounted) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final UserProfileEntity? profile = await sl<GetUserProfileUseCase>()(uid: widget.userId);
      final User? me = FirebaseAuth.instance.currentUser;
      bool isFriend = false;
      if (me != null) {
        isFriend = await sl<IsFriendUseCase>()(myUid: me.uid, otherUid: widget.userId);
      }
      LifeStatsEntity? lifeStats;
      if (profile != null && isFriend) {
        try {
          lifeStats = await sl<CalculateLifeStatsUseCase>().callForBirthDate(birthDate: profile.birthDate);
        } on Object catch (_) {
          lifeStats = null;
        }
      }
      if (!mounted) {
        return;
      }
      setState(() {
        _profile = profile;
        _isFriend = isFriend;
        _lifeStats = lifeStats;
        _loading = false;
      });
      _configureFriendLifeTicker(profile: profile, isFriend: isFriend);
    } catch (e) {
      if (!mounted) {
        return;
      }
      _friendLifeTicker?.cancel();
      _friendLifeTicker = null;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _sendRequest() async {
    final User? me = FirebaseAuth.instance.currentUser;
    if (me == null) {
      return;
    }
    final UserProfileEntity? meProfile = await sl<GetUserProfileUseCase>()(uid: me.uid);
    final String senderName = (meProfile?.displayName ?? me.displayName ?? '').trim();
    if (mounted) {
      await sl<SendFriendRequestUseCase>()(
        senderId: me.uid,
        receiverId: widget.userId,
        senderDisplayName: senderName.isNotEmpty ? senderName : context.l10n.otherUserMemberFallback,
      );
    }
    if (mounted) {
      context.showSuccessSnackBar(context.l10n.otherUserFriendRequestSent);
    }
  }

  @override
  Widget build(BuildContext context) {
    final NumberFormat nf = NumberFormat.decimalPattern(context.locale.toString());

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        leading: IconButton(icon: const Icon(CupertinoIcons.back), onPressed: () => GoRouter.of(context).pop()),
        title: Text(
          _profile?.displayName ?? context.l10n.otherUserProfileTitle,
          style: context.textTheme.sfProDisplayW700s20,
        ),
        actions: [
          if (_isFriend == true &&
              _profile != null &&
              FirebaseAuth.instance.currentUser?.uid != null &&
              FirebaseAuth.instance.currentUser!.uid != widget.userId)
            IconButton(
              tooltip: context.l10n.otherUserOpenChatTooltip,
              icon: Icon(Icons.chat_bubble_outline_rounded, color: context.color.grey950),
              onPressed: () {
                final String? me = FirebaseAuth.instance.currentUser?.uid;
                if (me == null || me.isEmpty) {
                  return;
                }
                context.push(AppRouter.chatConversationLocation(me, widget.userId, _profile!.displayName));
              },
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(child: Text(_error!, style: context.textTheme.interW400s14))
          : _profile == null
          ? Center(child: Text(context.l10n.userNotFound, style: context.textTheme.interW400s16))
          : _isFriend == true
          ? BlocProvider<FriendProfileMilestonesCubit>(
              create: (_) => sl<FriendProfileMilestonesCubit>(),
              child: OtherUserFriendProfileBody(
                friendUserId: widget.userId,
                profile: _profile!,
                lifeStats: _lifeStats,
                numberFormat: nf,
                onRefreshDashboard: () => _load(silent: true),
              ),
            )
          : ListView(
              padding: const .all(20),
              children: [
                Text(
                  '@${_profile!.username}',
                  style: context.textTheme.interW600s14.copyWith(color: context.color.primary),
                ),
                const SizedBox(height: 8),
                Text(_profile!.displayName, style: context.textTheme.sfProDisplayW900s30),
                if (_profile!.bio != null && _profile!.bio!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(_profile!.bio!, style: context.textTheme.interW400s14),
                ],
                const SizedBox(height: 20),
                if (_isFriend == false && FirebaseAuth.instance.currentUser?.uid != widget.userId)
                  FilledButton(
                    onPressed: _sendRequest,
                    child: Text(
                      context.l10n.otherUserAddFriend,
                      style: context.textTheme.interW600s16.copyWith(color: context.color.white),
                    ),
                  ),
              ],
            ),
    );
  }
}
