import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/extensions/extensions.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../cubit/user_profile_cubit.dart';
import '../cubit/user_profile_cubit_state.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final String uid = context.localSource.userID;
      if (uid.isNotEmpty) {
        context.read<UserProfileCubit>().load(uid: uid);
      }
    });
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<UserProfileCubit, UserProfileCubitState>(
    builder: (BuildContext context, UserProfileCubitState s) {
      final UserProfileEntity? p = s.profile;
      return Scaffold(
        backgroundColor: context.color.scaffoldBackground,
        appBar: AppBar(
          backgroundColor: context.color.scaffoldBackground,
          title: Text(context.l10n.profilePrivacyTitle, style: context.textTheme.sfProDisplayW700s20),
        ),
        body: p == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                children: [
                  SwitchListTile(
                    title: Text(context.l10n.privacyToggleStatsFriends, style: context.textTheme.interW500s14),
                    value: p.privacy.showStats,
                    onChanged: s.status.isLoading
                        ? null
                        : (bool v) => context.read<UserProfileCubit>().updatePrivacy(
                            uid: p.uid,
                            showStats: v,
                            showHabits: p.privacy.showHabits,
                            showMilestones: p.privacy.showMilestones,
                          ),
                  ),
                  SwitchListTile(
                    title: Text(context.l10n.privacyToggleHabitsFriends, style: context.textTheme.interW500s14),
                    value: p.privacy.showHabits,
                    onChanged: s.status.isLoading
                        ? null
                        : (bool v) => context.read<UserProfileCubit>().updatePrivacy(
                            uid: p.uid,
                            showStats: p.privacy.showStats,
                            showHabits: v,
                            showMilestones: p.privacy.showMilestones,
                          ),
                  ),
                  SwitchListTile(
                    title: Text(context.l10n.privacyToggleMilestonesFriends, style: context.textTheme.interW500s14),
                    value: p.privacy.showMilestones,
                    onChanged: s.status.isLoading
                        ? null
                        : (bool v) => context.read<UserProfileCubit>().updatePrivacy(
                            uid: p.uid,
                            showStats: p.privacy.showStats,
                            showHabits: p.privacy.showHabits,
                            showMilestones: v,
                          ),
                  ),
                ],
              ),
      );
    },
  );
}
