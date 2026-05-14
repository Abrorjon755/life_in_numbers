import 'package:flutter/material.dart';

/// Central palette: light neutrals stay warm–grey; dark neutrals are cool, layered, low-chroma so UI does not “shout”.
@immutable
final class ThemeColors extends ThemeExtension<ThemeColors> {
  const ThemeColors({
    required this.primary,
    required this.success,
    required this.error,
    required this.white,
    required this.black,
    required this.transparent,
    required this.scaffoldBackground,
    required this.grey60,
    required this.grey300,
    required this.grey500,
    required this.grey400,
    required this.grey950,
    required this.shimmer1,
    required this.shimmer2,
    required this.shimmer3,
    required this.cardSurface,
    required this.cardSurfaceSecondary,
    required this.accentGreen,
    required this.accentAmber,
    required this.accentRed,
    required this.progressTrack,
    required this.progressFill,
  });

  final Color primary;
  final Color success;
  final Color error;
  final Color white;
  final Color black;
  final Color transparent;
  final Color scaffoldBackground;
  final Color grey300;
  final Color grey500;
  final Color grey400;
  final Color grey950;
  final Color grey60;
  final Color shimmer1;
  final Color shimmer2;
  final Color shimmer3;
  final Color cardSurface;
  final Color cardSurfaceSecondary;
  final Color accentGreen;
  final Color accentAmber;
  final Color accentRed;
  final Color progressTrack;
  final Color progressFill;

  // --- Shared / light anchors ---
  static const primaryColor = Color(0xFF5F6FE8);
  static const successColor = Color(0xFF16A36A);
  static const errorColor = Color(0xFFE85D4C);
  static const whiteColor = Color(0xFFFFFFFF);
  static const blackColor = Color(0xFF000000);
  static const transparentColor = Colors.transparent;

  static const lightScaffoldBackgroundColor = Color(0xFFF8F9FB);
  static const grey300Color = Color(0xFFD0D5DD);
  static const grey60Color = Color(0xFFF0F2F6);
  static const grey500Color = Color(0xFF64748B);
  static const grey400Color = Color(0xFF94A3B8);
  static const grey950Color = Color(0xFF0F172A);

  static const shimmer1Color = Color(0xFFE8EAEF);
  static const shimmer2Color = Color(0xFFF1F3F8);
  static const shimmer3Color = Color(0xFFDDE1EA);

  static const cardSurfaceLightColor = Color(0xFFFFFFFF);
  static const cardSurfaceSecondaryLightColor = Color(0xFFF0F2F6);

  // --- Dark: stepped surfaces (scaffold < input fill < card < card secondary) ---
  static const darkScaffoldBackgroundColor = Color(0xFF0C0C10);
  static const darkInputFillColor = Color(0xFF14141A);
  static const cardSurfaceDarkColor = Color(0xFF1A1A22);
  static const cardSurfaceSecondaryDarkColor = Color(0xFF22222C);

  static const darkPrimaryColor = Color(0xFF9285FF);
  static const darkOnSurfaceColor = Color(0xFFE6E6EF);
  static const darkGreyMutedColor = Color(0xFF9898A8);
  static const darkGreyBorderColor = Color(0xFF3F3F4D);
  static const darkGreyWeakBorderColor = Color(0xFF2E2E38);

  static const accentMintColor = Color(0xFF34D3B0);
  static const accentAmberColor = Color(0xFFFFB86B);
  static const accentCoralColor = Color(0xFFFF8B8B);

  static const progressTrackLightColor = Color(0xFFE2E6EF);
  static const progressTrackDarkColor = Color(0xFF2E2E38);

  static const darkShimmer1Color = Color(0xFF202028);
  static const darkShimmer2Color = Color(0xFF18181E);
  static const darkShimmer3Color = Color(0xFF2A2A34);

  static const light = ThemeColors(
    primary: primaryColor,
    success: successColor,
    error: errorColor,
    white: whiteColor,
    black: blackColor,
    transparent: transparentColor,
    scaffoldBackground: lightScaffoldBackgroundColor,
    grey300: grey300Color,
    grey60: grey60Color,
    grey500: grey500Color,
    grey400: grey400Color,
    grey950: grey950Color,
    shimmer1: shimmer1Color,
    shimmer2: shimmer2Color,
    shimmer3: shimmer3Color,
    cardSurface: cardSurfaceLightColor,
    cardSurfaceSecondary: cardSurfaceSecondaryLightColor,
    accentGreen: accentMintColor,
    accentAmber: accentAmberColor,
    accentRed: accentCoralColor,
    progressTrack: progressTrackLightColor,
    progressFill: primaryColor,
  );

  static const dark = ThemeColors(
    primary: darkPrimaryColor,
    success: Color(0xFF3DDC9A),
    error: Color(0xFFFF8A80),
    white: whiteColor,
    black: blackColor,
    transparent: transparentColor,
    scaffoldBackground: darkScaffoldBackgroundColor,
    grey300: darkGreyWeakBorderColor,
    grey60: darkInputFillColor,
    grey500: darkGreyMutedColor,
    grey400: darkGreyBorderColor,
    grey950: darkOnSurfaceColor,
    shimmer1: darkShimmer1Color,
    shimmer2: darkShimmer2Color,
    shimmer3: darkShimmer3Color,
    cardSurface: cardSurfaceDarkColor,
    cardSurfaceSecondary: cardSurfaceSecondaryDarkColor,
    accentGreen: accentMintColor,
    accentAmber: accentAmberColor,
    accentRed: accentCoralColor,
    progressTrack: progressTrackDarkColor,
    progressFill: darkPrimaryColor,
  );

  @override
  ThemeExtension<ThemeColors> copyWith({
    Color? primary,
    Color? success,
    Color? error,
    Color? white,
    Color? black,
    Color? transparent,
    Color? scaffoldBackground,
    Color? grey300,
    Color? grey60,
    Color? grey500,
    Color? grey400,
    Color? grey950,
    Color? shimmer1,
    Color? shimmer2,
    Color? shimmer3,
    Color? cardSurface,
    Color? cardSurfaceSecondary,
    Color? accentGreen,
    Color? accentAmber,
    Color? accentRed,
    Color? progressTrack,
    Color? progressFill,
  }) => ThemeColors(
    primary: primary ?? this.primary,
    success: success ?? this.success,
    error: error ?? this.error,
    white: white ?? this.white,
    black: black ?? this.black,
    transparent: transparent ?? this.transparent,
    scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
    grey300: grey300 ?? this.grey300,
    grey60: grey60 ?? this.grey60,
    grey500: grey500 ?? this.grey500,
    grey400: grey400 ?? this.grey400,
    grey950: grey950 ?? this.grey950,
    shimmer1: shimmer1 ?? this.shimmer1,
    shimmer2: shimmer2 ?? this.shimmer2,
    shimmer3: shimmer3 ?? this.shimmer3,
    cardSurface: cardSurface ?? this.cardSurface,
    cardSurfaceSecondary: cardSurfaceSecondary ?? this.cardSurfaceSecondary,
    accentGreen: accentGreen ?? this.accentGreen,
    accentAmber: accentAmber ?? this.accentAmber,
    accentRed: accentRed ?? this.accentRed,
    progressTrack: progressTrack ?? this.progressTrack,
    progressFill: progressFill ?? this.progressFill,
  );

  @override
  ThemeExtension<ThemeColors> lerp(ThemeExtension<ThemeColors>? other, double t) => other is! ThemeColors
      ? this
      : ThemeColors(
          primary: Color.lerp(primary, other.primary, t)!,
          success: Color.lerp(success, other.success, t)!,
          error: Color.lerp(error, other.error, t)!,
          white: Color.lerp(white, other.white, t)!,
          black: Color.lerp(black, other.black, t)!,
          transparent: Color.lerp(transparent, other.transparent, t)!,
          scaffoldBackground: Color.lerp(scaffoldBackground, other.scaffoldBackground, t)!,
          grey300: Color.lerp(grey300, other.grey300, t)!,
          grey60: Color.lerp(grey60, other.grey60, t)!,
          grey500: Color.lerp(grey500, other.grey500, t)!,
          grey400: Color.lerp(grey400, other.grey400, t)!,
          grey950: Color.lerp(grey950, other.grey950, t)!,
          shimmer1: Color.lerp(shimmer1, other.shimmer1, t)!,
          shimmer2: Color.lerp(shimmer2, other.shimmer2, t)!,
          shimmer3: Color.lerp(shimmer3, other.shimmer3, t)!,
          cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
          cardSurfaceSecondary: Color.lerp(cardSurfaceSecondary, other.cardSurfaceSecondary, t)!,
          accentGreen: Color.lerp(accentGreen, other.accentGreen, t)!,
          accentAmber: Color.lerp(accentAmber, other.accentAmber, t)!,
          accentRed: Color.lerp(accentRed, other.accentRed, t)!,
          progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
          progressFill: Color.lerp(progressFill, other.progressFill, t)!,
        );
}
