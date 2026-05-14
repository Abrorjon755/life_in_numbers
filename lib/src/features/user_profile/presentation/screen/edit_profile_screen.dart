import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/extensions/extensions.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../cubit/user_profile_cubit.dart';
import '../cubit/user_profile_cubit_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _displayName = TextEditingController();
  final TextEditingController _bio = TextEditingController();
  bool _seeded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final String uid = context.localSource.userID;
      if (uid.isNotEmpty) {
        context.read<UserProfileCubit>().load(uid: uid);
      }
    });
  }

  @override
  void dispose() {
    _displayName.dispose();
    _bio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<UserProfileCubit, UserProfileCubitState>(
    listenWhen: (UserProfileCubitState p, UserProfileCubitState c) => p.status != c.status && c.status.isError,
    listener: (BuildContext context, UserProfileCubitState s) {
      if (s.errorMessage != null) {
        context.showErrorSnackBar(s.errorMessage!);
      }
    },
    builder: (BuildContext context, UserProfileCubitState s) {
      final UserProfileEntity? p = s.profile;
      if (p != null && !_seeded) {
        _displayName.text = p.displayName;
        _bio.text = p.bio ?? '';
        _seeded = true;
      }
      return Scaffold(
        backgroundColor: context.color.scaffoldBackground,
        appBar: AppBar(
          backgroundColor: context.color.scaffoldBackground,
          title: Text(context.l10n.profileNavEditTitle, style: context.textTheme.sfProDisplayW700s20),
          actions: [
            TextButton(
              onPressed: s.status.isLoading
                  ? null
                  : () async {
                      final String uid = context.localSource.userID;
                      await context.read<UserProfileCubit>().updateProfile(
                        uid: uid,
                        displayName: _displayName.text.trim(),
                        bio: _bio.text.trim().isEmpty ? null : _bio.text.trim(),
                      );
                      if (context.mounted) {
                        context.pop();
                      }
                    },
              child: Text(
                context.l10n.editProfileSave,
                style: context.textTheme.interW600s14.copyWith(color: context.color.primary),
              ),
            ),
          ],
        ),
        body: p == null && s.status.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const .all(20),
                children: [
                  TextField(
                    controller: _displayName,
                    decoration: InputDecoration(
                      labelText: context.l10n.editProfileDisplayNameLabel,
                      labelStyle: context.textTheme.interW400s14Grey500,
                    ),
                    style: context.textTheme.interW500s16,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _bio,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: context.l10n.editProfileBioLabel,
                      labelStyle: context.textTheme.interW400s14Grey500,
                    ),
                    style: context.textTheme.interW500s16,
                  ),
                ],
              ),
      );
    },
  );
}
