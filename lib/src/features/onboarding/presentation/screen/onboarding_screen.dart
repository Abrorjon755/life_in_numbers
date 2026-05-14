import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/widget/custom_text_field.dart';
import '../../../user_profile/domain/error/user_profile_exceptions.dart';
import '../../../user_profile/domain/usecase/check_username_available_use_case.dart';
import '../../../user_profile/domain/usecase/create_user_profile_use_case.dart';
import '../../../user_profile/domain/usecase/initialize_user_life_stats_use_case.dart';
import '../widget/birth_date_picker_widget.dart';
import '../state/onboarding_screen_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends OnboardingScreenState {
  int _step = 0;
  DateTime _selectedDate = DateTime(DateTime.now().year - 25);

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _displayNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  bool _busy = false;
  String? _usernameError;

  @override
  void dispose() {
    _usernameController.dispose();
    _displayNameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final l10n = context.l10n;
    final String username = _usernameController.text.trim();
    final String displayName = _displayNameController.text.trim();
    if (username.length < 3) {
      setState(() => _usernameError = l10n.onboardingErrorUsernameMinLength);
      return;
    }
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(username)) {
      setState(() => _usernameError = l10n.onboardingErrorUsernameChars);
      return;
    }
    if (displayName.isEmpty) {
      setState(() => _usernameError = l10n.onboardingErrorDisplayNameEmpty);
      return;
    }

    final User? firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser == null) {
      if (mounted) {
        context.showErrorSnackBar(l10n.onboardingErrorNotSignedIn);
      }
      return;
    }

    setState(() {
      _busy = true;
      _usernameError = null;
    });

    final bool available = await sl<CheckUsernameAvailableUseCase>().call(username: username);
    if (!available) {
      if (mounted) {
        setState(() {
          _busy = false;
          _usernameError = l10n.onboardingErrorUsernameTaken;
        });
      }
      return;
    }

    try {
      if (mounted) await context.localSource.setBirthDate(_selectedDate);
      await sl<CreateUserProfileUseCase>().call(
        uid: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        username: username,
        displayName: displayName,
        bio: _bioController.text.trim().isEmpty ? null : _bioController.text.trim(),
        birthDate: _selectedDate,
      );
      await sl<InitializeUserLifeStatsUseCase>().call(uid: firebaseUser.uid);
      if (!mounted) {
        return;
      }
      GoRouter.of(context).go(AppRouter.dashboard);
    } on UsernameAlreadyTakenException catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _usernameError = l10n.onboardingErrorUsernameTaken;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        context.showErrorSnackBar(e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: const .symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              const SizedBox(height: 24),
              Text(
                _step == 0 ? l10n.onboardingHeroStep0 : l10n.onboardingHeroStep1,
                textAlign: .center,
                style: context.textTheme.sfProDisplayW900s32,
              ),
              const SizedBox(height: 12),
              Text(
                _step == 0 ? l10n.onboardingSubtitleStep0 : l10n.onboardingSubtitleStep1,
                textAlign: .center,
                style: context.textTheme.interW400s14Grey500,
              ),
              const SizedBox(height: 24),
              if (_step == 0) ...[
                Expanded(
                  child: BirthDatePickerWidget(
                    initialDate: _selectedDate,
                    onChanged: (d) => setState(() => _selectedDate = d),
                  ),
                ),
                FilledButton(
                  onPressed: _busy
                      ? null
                      : () => setState(() {
                          _step = 1;
                        }),
                  style: FilledButton.styleFrom(
                    padding: const .symmetric(vertical: 16),
                    backgroundColor: context.color.primary,
                  ),
                  child: Text(
                    l10n.onboardingContinue,
                    style: context.textTheme.interW600s16.copyWith(color: context.color.white),
                  ),
                ),
              ] else ...[
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        Text(
                          l10n.onboardingUsernameLabel,
                          style: context.textTheme.interW600s12.copyWith(color: context.color.grey500),
                        ),
                        const SizedBox(height: 8),
                        CustomTextField(
                          controller: _usernameController,
                          fillColor: context.color.grey60,
                          style: context.textTheme.interW500s14,
                          hintText: l10n.onboardingUsernameHint,
                          focusedBorderColor: context.color.primary,
                          borderRadius: 16,
                          onChanged: (_) => setState(() => _usernameError = null),
                        ),
                        if (_usernameError != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            _usernameError!,
                            style: context.textTheme.interW400s14.copyWith(color: context.color.error),
                          ),
                        ],
                        const SizedBox(height: 16),
                        Text(
                          l10n.onboardingDisplayNameLabel,
                          style: context.textTheme.interW600s12.copyWith(color: context.color.grey500),
                        ),
                        const SizedBox(height: 8),
                        CustomTextField(
                          controller: _displayNameController,
                          fillColor: context.color.grey60,
                          style: context.textTheme.interW500s14,
                          hintText: l10n.onboardingDisplayNameHint,
                          focusedBorderColor: context.color.primary,
                          borderRadius: 16,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.onboardingBioLabel,
                          style: context.textTheme.interW600s12.copyWith(color: context.color.grey500),
                        ),
                        const SizedBox(height: 8),
                        CustomTextField(
                          controller: _bioController,
                          maxLines: 3,
                          fillColor: context.color.grey60,
                          style: context.textTheme.interW500s14,
                          hintText: l10n.onboardingBioHint,
                          focusedBorderColor: context.color.primary,
                          borderRadius: 16,
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    TextButton(
                      onPressed: _busy ? null : () => setState(() => _step = 0),
                      child: Text(
                        l10n.onboardingBack,
                        style: context.textTheme.interW600s14.copyWith(color: context.color.grey500),
                      ),
                    ),
                    const Spacer(),
                    Expanded(
                      flex: 2,
                      child: FilledButton(
                        onPressed: _busy ? null : _finish,
                        style: FilledButton.styleFrom(
                          padding: const .symmetric(vertical: 16),
                          backgroundColor: context.color.primary,
                        ),
                        child: _busy
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(strokeWidth: 2, color: context.color.white),
                              )
                            : Text(
                                l10n.onboardingStart,
                                style: context.textTheme.interW600s16.copyWith(color: context.color.white),
                              ),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
