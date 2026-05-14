import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import 'theme_colors.dart';
import 'theme_text_style.dart';

Widget _cupertinoBackButtonIcon(BuildContext context) {
  final IconThemeData iconTheme = IconTheme.of(context);
  return Icon(CupertinoIcons.back, size: iconTheme.size ?? 26, color: iconTheme.color);
}

ActionIconThemeData _cupertinoActionIconTheme() =>
    const ActionIconThemeData(backButtonIconBuilder: _cupertinoBackButtonIcon);

/// {@template theme}
/// App theme data.
/// {@endtemplate}
extension type AppThemeData._(ThemeData data) implements ThemeData {
  /// {@macro theme}
  factory AppThemeData.light({String? fontFamily}) => ._(_appLightTheme(fontFamily));

  /// {@macro theme}
  factory AppThemeData.dark({String? fontFamily}) => ._(_appDarkTheme(fontFamily));
}

/// Extension on [ThemeData] to provide App theme data.
extension AutoThemeExtension on ThemeData {
  /// Returns the App theme colors.
  ThemeColors get appColors =>
      extension<ThemeColors>() ??
      switch (brightness) {
        .light => .light,
        .dark => .dark,
      };

  ThemeTextStyles get appTextStyles =>
      extension<ThemeTextStyles>() ??
      switch (brightness) {
        .light => .light,
        .dark => .dark,
      };
}

NavigationBarThemeData _navigationBarThemeLight(String? fontFamily) => NavigationBarThemeData(
  backgroundColor: ThemeColors.lightScaffoldBackgroundColor,
  surfaceTintColor: ThemeColors.transparentColor,
  shadowColor: ThemeColors.transparentColor,
  elevation: 0,
  height: 72,
  indicatorColor: ThemeColors.primaryColor.withValues(alpha: 0.2),
  indicatorShape: RoundedRectangleBorder(borderRadius: .circular(18)),
  labelBehavior: .alwaysShow,
  labelPadding: const .only(top: 4),
  labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((Set<WidgetState> states) {
    final bool selected = states.contains(WidgetState.selected);
    final Color color = selected ? ThemeColors.primaryColor : ThemeColors.grey500Color;
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 12,
      fontWeight: .w600,
      height: 1.15,
      letterSpacing: 0.15,
      overflow: .ellipsis,
      color: color,
    );
  }),
  iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((Set<WidgetState> states) {
    final bool selected = states.contains(WidgetState.selected);
    final Color color = selected ? ThemeColors.primaryColor : ThemeColors.grey500Color;
    return IconThemeData(color: color, size: 24);
  }),
  overlayColor: WidgetStateProperty.resolveWith<Color?>(
    (Set<WidgetState> states) => states.contains(WidgetState.pressed)
        ? ThemeColors.primaryColor.withValues(alpha: 0.1)
        : states.contains(WidgetState.focused)
        ? ThemeColors.primaryColor.withValues(alpha: 0.08)
        : null,
  ),
);

NavigationBarThemeData _navigationBarThemeDark(String? fontFamily) => NavigationBarThemeData(
  backgroundColor: ThemeColors.darkScaffoldBackgroundColor,
  surfaceTintColor: ThemeColors.transparentColor,
  shadowColor: ThemeColors.transparentColor,
  elevation: 0,
  height: 72,
  indicatorColor: ThemeColors.darkPrimaryColor.withValues(alpha: 0.28),
  indicatorShape: RoundedRectangleBorder(borderRadius: .circular(18)),
  labelBehavior: .alwaysShow,
  labelPadding: const .only(top: 4),
  labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((Set<WidgetState> states) {
    final bool selected = states.contains(WidgetState.selected);
    final Color color = selected ? ThemeColors.darkPrimaryColor : ThemeColors.darkGreyMutedColor;
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 12,
      fontWeight: .w600,
      height: 1.15,
      letterSpacing: 0.15,
      overflow: .ellipsis,
      color: color,
    );
  }),
  iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((Set<WidgetState> states) {
    final bool selected = states.contains(WidgetState.selected);
    final Color color = selected ? ThemeColors.darkPrimaryColor : ThemeColors.darkGreyMutedColor;
    return IconThemeData(color: color, size: 24);
  }),
  overlayColor: WidgetStateProperty.resolveWith<Color?>(
    (Set<WidgetState> states) => states.contains(WidgetState.pressed)
        ? ThemeColors.darkPrimaryColor.withValues(alpha: 0.12)
        : states.contains(WidgetState.focused)
        ? ThemeColors.darkPrimaryColor.withValues(alpha: 0.1)
        : null,
  ),
);

ThemeData _appLightTheme(String? fontFamily) => ThemeData(
  fontFamily: fontFamily,
  brightness: .light,
  useMaterial3: true,
  scaffoldBackgroundColor: ThemeColors.lightScaffoldBackgroundColor,
  colorScheme: const .light(
    surface: ThemeColors.lightScaffoldBackgroundColor,
    onSurface: ThemeColors.grey950Color,
    primary: ThemeColors.primaryColor,
    onPrimary: ThemeColors.whiteColor,
    secondary: ThemeColors.cardSurfaceSecondaryLightColor,
    onSecondary: ThemeColors.grey950Color,
    error: ThemeColors.errorColor,
    onError: ThemeColors.whiteColor,
    outline: ThemeColors.grey300Color,
  ),
  appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0, scrolledUnderElevation: 0),
  actionIconTheme: _cupertinoActionIconTheme(),
  navigationBarTheme: _navigationBarThemeLight(fontFamily),
  extensions: <ThemeExtension<Object?>>{ThemeColors.light, ThemeTextStyles.light},
);

ThemeData _appDarkTheme(String? fontFamily) => ThemeData(
  fontFamily: fontFamily,
  brightness: .dark,
  useMaterial3: true,
  scaffoldBackgroundColor: ThemeColors.darkScaffoldBackgroundColor,
  colorScheme: const .dark(
    surface: ThemeColors.darkScaffoldBackgroundColor,
    onSurface: ThemeColors.darkOnSurfaceColor,
    onSurfaceVariant: ThemeColors.darkGreyMutedColor,
    primary: ThemeColors.darkPrimaryColor,
    onPrimary: ThemeColors.whiteColor,
    primaryContainer: ThemeColors.cardSurfaceSecondaryDarkColor,
    onPrimaryContainer: ThemeColors.darkOnSurfaceColor,
    secondary: ThemeColors.accentMintColor,
    onSecondary: ThemeColors.blackColor,
    tertiary: ThemeColors.accentAmberColor,
    surfaceContainerHighest: ThemeColors.cardSurfaceDarkColor,
    surfaceContainerHigh: ThemeColors.cardSurfaceSecondaryDarkColor,
    error: ThemeColors.errorColor,
    onError: ThemeColors.whiteColor,
    outline: ThemeColors.darkGreyBorderColor,
    outlineVariant: ThemeColors.darkGreyWeakBorderColor,
  ),
  appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0, scrolledUnderElevation: 0),
  actionIconTheme: _cupertinoActionIconTheme(),
  navigationBarTheme: _navigationBarThemeDark(fontFamily),
  dividerTheme: const DividerThemeData(color: ThemeColors.darkGreyWeakBorderColor, thickness: 1),
  extensions: <ThemeExtension<Object?>>{ThemeColors.dark, ThemeTextStyles.dark},
);
