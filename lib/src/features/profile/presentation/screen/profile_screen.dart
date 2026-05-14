import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/shared/settings/presentation/bloc/settings_cubit.dart';
import '../../../../core/shared/settings/presentation/bloc/settings_state.dart';
import '../../../../core/theme/theme_colors.dart';
import '../../../auth/presentation/bloc/auth_cubit.dart';
import '../../../auth/presentation/bloc/auth_cubit_state.dart';
import '../../../friends/domain/usecase/get_friend_count_use_case.dart';
import '../../../user_profile/domain/entities/user_profile_entity.dart';
import '../../../user_profile/presentation/cubit/user_profile_cubit.dart';
import '../../../user_profile/presentation/cubit/user_profile_cubit_state.dart';

const List<({String code, Locale locale})> _kProfileLocales = <({String code, Locale locale})>[
  (code: 'en', locale: Locale('en')),
  (code: 'ru', locale: Locale('ru')),
  (code: 'uz', locale: Locale('uz')),
];

String _profileLanguageTitle(AppLocalizations l10n, String languageCode) => switch (languageCode) {
  'ru' => l10n.loginLanguageRussian,
  'uz' => l10n.loginLanguageUzbek,
  _ => l10n.loginLanguageEnglish,
};

String _profileLanguageDetail(AppLocalizations l10n, String languageCode) => switch (languageCode) {
  'ru' => l10n.profileLanguageSubtitleRu,
  'uz' => l10n.profileLanguageSubtitleUz,
  _ => l10n.profileLanguageSubtitleEn,
};

String _themeDetail(AppLocalizations l10n, ThemeMode mode) => switch (mode) {
  .system => l10n.profileThemeModeSubtitleSystem,
  .light => l10n.profileThemeModeSubtitleLight,
  .dark => l10n.profileThemeModeSubtitleDark,
};

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _friendCount = 0;

  Future<void> _loadFriendCount() async {
    final String uid = context.localSource.userID;
    if (uid.isEmpty) return;
    final int c = await sl<GetFriendCountUseCase>()(uid: uid);
    if (mounted) {
      setState(() => _friendCount = c);
    }
  }

  Future<void> _onRefresh() async {
    final String uid = context.localSource.userID;
    if (uid.isEmpty) return;
    await context.read<UserProfileCubit>().load(uid: uid);
    await _loadFriendCount();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final String uid = context.localSource.userID;
      if (uid.isNotEmpty) {
        context.read<UserProfileCubit>().load(uid: uid);
        await _loadFriendCount();
      }
    });
  }

  String _localeDisplayName(Locale locale) => _profileLanguageTitle(context.l10n, locale.languageCode);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.color.scaffoldBackground,
    appBar: AppBar(
      backgroundColor: context.color.scaffoldBackground,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Text(context.l10n.profileTitle, style: context.textTheme.sfProDisplayW700s20),
      centerTitle: false,
    ),
    body: BlocListener<AuthCubit, AuthCubitState>(
      listenWhen: (AuthCubitState previous, AuthCubitState current) =>
          previous.status != current.status && current.action == .logout,
      listener: (BuildContext context, AuthCubitState state) {
        if (state.status.isSuccess) {
          GoRouterHelper(context).go(AppRouter.initial);
        }
      },
      child: RefreshIndicator(
        edgeOffset: 8,
        color: context.color.primary,
        onRefresh: _onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const .fromLTRB(20, 4, 20, 120),
          children: [
            BlocBuilder<UserProfileCubit, UserProfileCubitState>(
              builder: (BuildContext context, UserProfileCubitState s) {
                if (s.status.isLoading && s.profile == null) {
                  return const _ProfileHeaderSkeleton();
                }
                final UserProfileEntity? p = s.profile;
                if (p == null) {
                  return _ProfileLoadErrorCard(
                    onRetry: () {
                      final String uid = context.localSource.userID;
                      if (uid.isNotEmpty) {
                        context.read<UserProfileCubit>().load(uid: uid);
                      }
                    },
                  );
                }
                return _ProfileHeaderCard(profile: p, friendCount: _friendCount);
              },
            ),
            const SizedBox(height: 28),
            _SectionLabel(text: context.l10n.profileSectionSocial),
            const SizedBox(height: 10),
            _ProfileNavTile(
              icon: Icons.group_outlined,
              iconBackground: context.color.primary.withValues(alpha: 0.12),
              title: context.l10n.profileFriendsTitle,
              subtitle: _friendCount == 0
                  ? context.l10n.profileFriendsSubtitleEmpty
                  : context.l10n.profileFriendsConnections(_friendCount),
              badgeCount: _friendCount > 0 ? _friendCount : null,
              onTap: () => GoRouterHelper(context).push(AppRouter.friends),
            ),
            const SizedBox(height: 28),
            _SectionLabel(text: context.l10n.profileSectionAccount),
            const SizedBox(height: 10),
            _ProfileNavTile(
              icon: Icons.edit_outlined,
              iconBackground: context.color.accentAmber.withValues(alpha: 0.18),
              title: context.l10n.profileNavEditTitle,
              subtitle: context.l10n.profileNavEditSubtitle,
              onTap: () => GoRouterHelper(context).push(AppRouter.profileEdit),
            ),
            const SizedBox(height: 8),
            _ProfileNavTile(
              icon: Icons.lock_outline_rounded,
              iconBackground: context.color.accentGreen.withValues(alpha: 0.14),
              title: context.l10n.profileNavPrivacyTitle,
              subtitle: context.l10n.profileNavPrivacySubtitle,
              onTap: () => GoRouterHelper(context).push(AppRouter.profilePrivacy),
            ),
            const SizedBox(height: 8),
            _BirthDateTile(),
            const SizedBox(height: 28),
            _SectionLabel(text: context.l10n.profileSectionAppearance),
            const SizedBox(height: 10),
            BlocBuilder<SettingsCubit, SettingsState>(
              builder: (BuildContext context, SettingsState state) {
                final SettingsCubit cubit = context.read<SettingsCubit>();
                final l10n = context.l10n;
                return Material(
                  color: context.color.cardSurface,
                  borderRadius: .circular(16),
                  clipBehavior: .antiAlias,
                  child: Padding(
                    padding: const .fromLTRB(16, 14, 16, 16),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.palette_outlined, size: 20, color: context.color.grey500),
                            const SizedBox(width: 10),
                            Text(l10n.profileThemeLabel, style: context.textTheme.interW600s14),
                          ],
                        ),
                        const SizedBox(height: 14),
                        for (final ThemeMode mode in ThemeMode.values)
                          Padding(
                            padding: const .only(bottom: 10),
                            child: _SelectableThemeTile(
                              selected: state.themeMode == mode,
                              icon: switch (mode) {
                                .system => Icons.brightness_auto_rounded,
                                .light => Icons.light_mode_outlined,
                                .dark => Icons.dark_mode_outlined,
                              },
                              title: switch (mode) {
                                .system => l10n.themeModeSystem,
                                .light => l10n.themeModeLight,
                                .dark => l10n.themeModeDark,
                              },
                              subtitle: _themeDetail(l10n, mode),
                              onTap: () {
                                if (state.themeMode == mode) {
                                  return;
                                }
                                HapticFeedback.selectionClick();
                                cubit.updateThemeMode(mode);
                              },
                            ),
                          ),
                        Text(
                          l10n.profileAppearanceHint,
                          style: context.textTheme.interW400s12Grey500.copyWith(height: 1.4),
                        ),
                        Padding(
                          padding: const .symmetric(vertical: 14),
                          child: Divider(height: 1, color: context.color.grey300.withValues(alpha: 0.72)),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.language_rounded, color: context.color.grey500),
                          title: Text(l10n.profileLanguageLabel, style: context.textTheme.interW600s14),
                          subtitle: Text(
                            _localeDisplayName(state.locale),
                            style: context.textTheme.interW400s12Grey500,
                          ),
                          trailing: Row(
                            mainAxisSize: .min,
                            children: [
                              Text(
                                state.locale.languageCode.toUpperCase(),
                                style: context.textTheme.interW600s12.copyWith(
                                  letterSpacing: 0.65,
                                  fontSize: 11,
                                  color: context.color.grey400,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(Icons.keyboard_arrow_down_rounded, color: context.color.grey400, size: 22),
                            ],
                          ),
                          shape: RoundedRectangleBorder(borderRadius: .circular(12)),
                          onTap: () => _LanguagePickerSheet.show(context),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            Text(
              context.l10n.profileSessionLabel,
              style: context.textTheme.interW600s12.copyWith(color: context.color.grey500, letterSpacing: 0.6),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: .infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: context.read<AuthCubit>().logout,
                icon: Icon(Icons.logout_rounded, size: 20, color: context.color.error),
                label: Text(
                  context.l10n.profileMenuLogout,
                  style: context.textTheme.interW600s14.copyWith(color: context.color.error),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.color.error,
                  side: BorderSide(color: context.color.error.withValues(alpha: 0.45)),
                  shape: RoundedRectangleBorder(borderRadius: .circular(16)),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

final class _SelectableThemeTile extends StatelessWidget {
  const _SelectableThemeTile({
    required this.selected,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeColors c = context.color;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: .circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 165),
          curve: Curves.easeOutCubic,
          padding: const .fromLTRB(14, 13, 12, 13),
          decoration: BoxDecoration(
            borderRadius: .circular(14),
            border: Border.all(width: selected ? 2 : 1, color: selected ? c.primary : c.grey300.withValues(alpha: 0.9)),
            color: selected ? c.primary.withValues(alpha: 0.09) : c.cardSurfaceSecondary,
          ),
          child: Row(
            crossAxisAlignment: .start,
            children: [
              Padding(
                padding: const .only(top: 2),
                child: Icon(icon, size: 26, color: selected ? c.primary : c.grey500),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(title, style: context.textTheme.interW600s14.copyWith(height: 1.22)),
                    const SizedBox(height: 5),
                    Text(subtitle, style: context.textTheme.interW400s12Grey500.copyWith(height: 1.35)),
                  ],
                ),
              ),
              Padding(
                padding: const .only(left: 8, top: 2),
                child: Icon(
                  selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                  size: 22,
                  color: selected ? c.primary : c.grey400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _LanguagePickerSheet {
  const _LanguagePickerSheet._();

  static Future<void> show(BuildContext parentContext) async {
    final SettingsCubit cubit = parentContext.read<SettingsCubit>();
    await showModalBottomSheet<void>(
      context: parentContext,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.38),
      isScrollControlled: true,
      builder: (BuildContext modalContext) {
        final double topInset = MediaQuery.paddingOf(modalContext).top + 10;
        return Padding(
          padding: .only(top: topInset),
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.5,
            minChildSize: 0.31,
            maxChildSize: 0.94,
            builder: (BuildContext dragContext, ScrollController scrollController) {
              final ThemeColors palette = dragContext.color;
              final EdgeInsets pad = .fromLTRB(12, 8, 12, 22 + MediaQuery.paddingOf(dragContext).bottom);
              return Material(
                color: palette.cardSurface,
                elevation: 4,
                shadowColor: Colors.black.withValues(alpha: 0.12),
                surfaceTintColor: Colors.transparent,
                borderRadius: const .vertical(top: .circular(24)),
                clipBehavior: .antiAlias,
                child: BlocProvider<SettingsCubit>.value(
                  value: cubit,
                  child: BlocBuilder<SettingsCubit, SettingsState>(
                    builder: (BuildContext context, SettingsState state) {
                      final AppLocalizations l10n = context.l10n;

                      Future<void> applyLocale(({String code, Locale locale}) row) async {
                        HapticFeedback.selectionClick();
                        if (state.locale.languageCode == row.locale.languageCode) {
                          if (dragContext.mounted) {
                            Navigator.of(dragContext).pop();
                          }
                          return;
                        }
                        await cubit.updateLocale(row.locale);
                        if (dragContext.mounted) {
                          Navigator.of(dragContext).pop();
                        }
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!parentContext.mounted) return;
                          parentContext.showSuccessSnackBar(parentContext.l10n.profileLanguageUpdated);
                        });
                      }

                      return ListView(
                        controller: scrollController,
                        physics: const BouncingScrollPhysics(),
                        padding: pad,
                        children: [
                          Center(
                            child: Container(
                              width: 40,
                              height: 5,
                              decoration: BoxDecoration(
                                borderRadius: .circular(999),
                                color: palette.grey300.withValues(alpha: 0.95),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Padding(
                            padding: const .symmetric(horizontal: 10),
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  l10n.settingsLanguageTitle,
                                  style: context.textTheme.sfProDisplayW700s20.copyWith(fontSize: 20),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  l10n.profileLanguageSheetHint,
                                  style: context.textTheme.interW400s14Grey500.copyWith(height: 1.45),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          for (final ({String code, Locale locale}) row in _kProfileLocales)
                            Padding(
                              padding: const .only(bottom: 10),
                              child: Material(
                                color: row.locale.languageCode == state.locale.languageCode
                                    ? palette.primary.withValues(alpha: 0.08)
                                    : palette.cardSurfaceSecondary.withValues(alpha: 0.9),
                                borderRadius: .circular(16),
                                clipBehavior: .antiAlias,
                                child: InkWell(
                                  borderRadius: .circular(16),
                                  onTap: () => applyLocale(row),
                                  child: Padding(
                                    padding: const .fromLTRB(14, 12, 12, 12),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: palette.primary.withValues(alpha: 0.12),
                                          child: Icon(Icons.language_rounded, color: palette.primary, size: 20),
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: .start,
                                            children: [
                                              Text(
                                                _profileLanguageTitle(l10n, row.code),
                                                style: context.textTheme.interW600s14.copyWith(height: 1.2),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '${row.code.toUpperCase()} · ${_profileLanguageDetail(l10n, row.code)}',
                                                style: context.textTheme.interW400s12Grey500.copyWith(height: 1.3),
                                              ),
                                            ],
                                          ),
                                        ),
                                        if (row.locale.languageCode == state.locale.languageCode)
                                          Icon(Icons.check_circle_rounded, color: palette.primary, size: 26)
                                        else
                                          Padding(
                                            padding: const .only(right: 4),
                                            child: Icon(Icons.circle_outlined, color: palette.grey400, size: 24),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          const SizedBox(height: 10),
                          Center(
                            child: TextButton(
                              onPressed: () => Navigator.of(dragContext).pop(),
                              child: Text(l10n.commonClose, style: context.textTheme.interW600s14),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

final class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    style: context.textTheme.interW600s12.copyWith(color: context.color.grey500, letterSpacing: 0.8),
  );
}

final class _ProfileHeaderSkeleton extends StatelessWidget {
  const _ProfileHeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    final ThemeColors c = context.color;

    return Material(
      color: c.cardSurface,
      borderRadius: .circular(20),
      child: Padding(
        padding: const .all(20),
        child: Row(
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(color: c.grey60, shape: .circle),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Container(
                    height: 22,
                    width: 160,
                    decoration: BoxDecoration(color: c.grey60, borderRadius: .circular(6)),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 14,
                    width: 120,
                    decoration: BoxDecoration(color: c.grey60, borderRadius: .circular(6)),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 12,
                    width: .infinity,
                    decoration: BoxDecoration(color: c.grey60, borderRadius: .circular(6)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _ProfileLoadErrorCard extends StatelessWidget {
  const _ProfileLoadErrorCard({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Material(
    color: context.color.cardSurface,
    borderRadius: .circular(20),
    child: Padding(
      padding: const .all(24),
      child: Column(
        children: [
          Icon(Icons.cloud_off_outlined, size: 40, color: context.color.grey400),
          const SizedBox(height: 12),
          Text(context.l10n.profileLoadErrorTitle, textAlign: .center, style: context.textTheme.interW600s14),
          const SizedBox(height: 6),
          Text(context.l10n.profileLoadErrorSubtitle, textAlign: .center, style: context.textTheme.interW400s14Grey500),
          const SizedBox(height: 16),
          FilledButton.tonal(
            onPressed: onRetry,
            child: Text(context.l10n.commonRetry, style: context.textTheme.interW600s14),
          ),
        ],
      ),
    ),
  );
}

final class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({required this.profile, required this.friendCount});

  final UserProfileEntity profile;
  final int friendCount;

  String _initials(String name, String username) {
    final String trimmed = name.trim();
    if (trimmed.isEmpty) {
      return username.isNotEmpty ? username[0].toUpperCase() : '?';
    }
    final List<String> parts = trimmed.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return trimmed.length >= 2 ? trimmed.substring(0, 2).toUpperCase() : trimmed[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final String initials = _initials(profile.displayName, profile.username);

    return Material(
      color: context.color.cardSurface,
      borderRadius: .circular(20),
      elevation: 0,
      child: Padding(
        padding: const .fromLTRB(20, 20, 20, 18),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              crossAxisAlignment: .start,
              children: [
                _Avatar(photoUrl: profile.photoUrl, initials: initials),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        profile.displayName,
                        style: context.textTheme.sfProDisplayW800s36.copyWith(fontSize: 22, height: 1.15),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const .symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: context.color.primary.withValues(alpha: 0.1),
                          borderRadius: .circular(20),
                        ),
                        child: Text(
                          '@${profile.username}',
                          style: context.textTheme.interW600s12.copyWith(color: context.color.primary),
                        ),
                      ),
                      if (friendCount > 0) ...[
                        const SizedBox(height: 10),
                        Text(
                          context.l10n.profileFriendsCountBadge(friendCount.toDouble()),
                          style: context.textTheme.interW400s14Grey500,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (profile.bio != null && profile.bio!.trim().isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(profile.bio!.trim(), style: context.textTheme.interW400s14.copyWith(height: 1.45)),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: .infinity,
              child: FilledButton.tonalIcon(
                onPressed: () => GoRouterHelper(context).push(AppRouter.profileEdit),
                icon: Icon(Icons.edit_outlined, size: 20, color: context.color.primary),
                label: Text(
                  context.l10n.profileNavEditTitle,
                  style: context.textTheme.interW600s14.copyWith(color: context.color.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _Avatar extends StatelessWidget {
  const _Avatar({required this.photoUrl, required this.initials});

  final String? photoUrl;
  final String initials;

  @override
  Widget build(BuildContext context) {
    final double r = 44;
    final Widget fallback = Text(
      initials,
      style: context.textTheme.sfProDisplayW800s36.copyWith(fontSize: 20, color: context.color.primary),
    );

    return Container(
      width: r * 2,
      height: r * 2,
      decoration: BoxDecoration(
        shape: .circle,
        border: Border.all(color: context.color.primary.withValues(alpha: 0.22), width: 2),
        color: context.color.grey60,
      ),
      clipBehavior: .antiAlias,
      child: photoUrl != null && photoUrl!.isNotEmpty
          ? CachedNetworkImage(
              imageUrl: photoUrl!,
              fit: .cover,
              placeholder: (_, _) => Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2, color: context.color.primary),
                ),
              ),
              errorWidget: (_, _, _) => Center(child: fallback),
            )
          : Center(child: fallback),
    );
  }
}

final class _ProfileNavTile extends StatelessWidget {
  const _ProfileNavTile({
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.badgeCount,
  });

  final IconData icon;
  final Color iconBackground;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) => Material(
    color: context.color.cardSurface,
    borderRadius: .circular(16),
    clipBehavior: .antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const .symmetric(horizontal: 14, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: iconBackground, borderRadius: .circular(12)),
              child: Icon(icon, color: context.colorScheme.onSurface, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(title, style: context.textTheme.interW600s14),
                  const SizedBox(height: 2),
                  Text(subtitle, style: context.textTheme.interW400s12.copyWith(color: context.color.grey500)),
                ],
              ),
            ),
            if (badgeCount != null)
              Padding(
                padding: const .only(right: 4),
                child: Container(
                  padding: const .symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.color.primary.withValues(alpha: 0.14),
                    borderRadius: .circular(10),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: context.textTheme.interW600s12.copyWith(color: context.color.primary),
                  ),
                ),
              ),
            Icon(Icons.chevron_right_rounded, color: context.color.grey400),
          ],
        ),
      ),
    ),
  );
}

final class _BirthDateTile extends StatefulWidget {
  @override
  State<_BirthDateTile> createState() => _BirthDateTileState();
}

class _BirthDateTileState extends State<_BirthDateTile> {
  @override
  Widget build(BuildContext context) {
    final DateTime? birth = context.localSource.birthDate;
    final String text = birth != null
        ? '${birth.year}-${birth.month.toString().padLeft(2, '0')}-${birth.day.toString().padLeft(2, '0')}'
        : context.l10n.profileBirthDateNotSet;

    return Material(
      color: context.color.cardSurface,
      borderRadius: .circular(16),
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: () async {
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: birth ?? DateTime(1999),
            firstDate: DateTime(1900),
            lastDate: .now(),
          );
          if (picked != null && context.mounted) {
            await context.localSource.setBirthDate(picked);
            setState(() {});
          }
        },
        child: Padding(
          padding: const .symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: context.color.accentAmber.withValues(alpha: 0.18),
                  borderRadius: .circular(12),
                ),
                child: Icon(Icons.cake_outlined, color: context.colorScheme.onSurface, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(context.l10n.profileBirthDateLabel, style: context.textTheme.interW600s14),
                    const SizedBox(height: 2),
                    Text(
                      context.l10n.profileBirthDateSubtitle,
                      style: context.textTheme.interW400s12.copyWith(color: context.color.grey500),
                    ),
                    const SizedBox(height: 4),
                    Text(text, style: context.textTheme.interW500s14),
                  ],
                ),
              ),
              Icon(Icons.calendar_today_outlined, size: 20, color: context.color.grey400),
            ],
          ),
        ),
      ),
    );
  }
}
