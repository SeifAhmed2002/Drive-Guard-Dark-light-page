import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Dark and Light tokens (same names as the Figma "Color" collection).
/// Use AppPalette.of(context) in the dashboard screens.
class AppPalette {
  final Color bgCanvas, bgSurface, bgRaised;
  final Color borderDefault, borderStrong;
  final Color textPrimary, textSecondary, textOnAccent;
  final Color accentDefault, accentHover, accentSubtle;
  final Color safeDefault, safeSubtle, safeSolid;
  final Color warningDefault, warningSubtle, warningSolid;
  final Color dangerDefault, dangerSubtle, dangerSolid;
  final Color infoSolid, focusRing, brandLens;

  const AppPalette({
    required this.bgCanvas,
    required this.bgSurface,
    required this.bgRaised,
    required this.borderDefault,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textOnAccent,
    required this.accentDefault,
    required this.accentHover,
    required this.accentSubtle,
    required this.safeDefault,
    required this.safeSubtle,
    required this.safeSolid,
    required this.warningDefault,
    required this.warningSubtle,
    required this.warningSolid,
    required this.dangerDefault,
    required this.dangerSubtle,
    required this.dangerSolid,
    required this.infoSolid,
    required this.focusRing,
    required this.brandLens,
  });

  static const dark = AppPalette(
    bgCanvas: AppColorsDark.bgCanvas,
    bgSurface: AppColorsDark.bgSurface,
    bgRaised: AppColorsDark.bgRaised,
    borderDefault: AppColorsDark.borderDefault,
    borderStrong: AppColorsDark.borderStrong,
    textPrimary: AppColorsDark.textPrimary,
    textSecondary: AppColorsDark.textSecondary,
    textOnAccent: AppColorsDark.textOnAccent,
    accentDefault: AppColorsDark.accentDefault,
    accentHover: AppColorsDark.accentHover,
    accentSubtle: AppColorsDark.accentSubtle,
    safeDefault: AppColorsDark.safeDefault,
    safeSubtle: AppColorsDark.safeSubtle,
    safeSolid: AppColorsDark.safeSolid,
    warningDefault: AppColorsDark.warningDefault,
    warningSubtle: AppColorsDark.warningSubtle,
    warningSolid: AppColorsDark.warningSolid,
    dangerDefault: AppColorsDark.dangerDefault,
    dangerSubtle: AppColorsDark.dangerSubtle,
    dangerSolid: AppColorsDark.dangerSolid,
    infoSolid: AppColorsDark.infoSolid,
    focusRing: AppColorsDark.focusRing,
    brandLens: AppColorsDark.brandLens,
  );

  static const light = AppPalette(
    bgCanvas: AppColorsLight.bgCanvas,
    bgSurface: AppColorsLight.bgSurface,
    bgRaised: AppColorsLight.bgRaised,
    borderDefault: AppColorsLight.borderDefault,
    borderStrong: AppColorsLight.borderStrong,
    textPrimary: AppColorsLight.textPrimary,
    textSecondary: AppColorsLight.textSecondary,
    textOnAccent: AppColorsLight.textOnAccent,
    accentDefault: AppColorsLight.accentDefault,
    accentHover: AppColorsLight.accentHover,
    accentSubtle: AppColorsLight.accentSubtle,
    safeDefault: AppColorsLight.safeDefault,
    safeSubtle: AppColorsLight.safeSubtle,
    safeSolid: AppColorsLight.safeSolid,
    warningDefault: AppColorsLight.warningDefault,
    warningSubtle: AppColorsLight.warningSubtle,
    warningSolid: AppColorsLight.warningSolid,
    dangerDefault: AppColorsLight.dangerDefault,
    dangerSubtle: AppColorsLight.dangerSubtle,
    dangerSolid: AppColorsLight.dangerSolid,
    infoSolid: AppColorsLight.infoSolid,
    focusRing: AppColorsLight.focusRing,
    brandLens: AppColorsLight.brandLens,
  );

  static AppPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

/// Dashboard theme mode (Settings → Appearance changes this).
final ValueNotifier<ThemeMode> dashboardThemeMode = ValueNotifier(ThemeMode.dark);

ThemeData buildAppTheme(Brightness brightness) {
  final p = brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: p.bgCanvas,
    dividerColor: p.borderDefault,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: p.accentDefault,
      onPrimary: p.textOnAccent,
      secondary: p.safeDefault,
      onSecondary: p.textOnAccent,
      error: p.dangerDefault,
      onError: p.textOnAccent,
      surface: p.bgSurface,
      onSurface: p.textPrimary,
    ),
  );
}