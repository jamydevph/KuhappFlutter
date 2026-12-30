import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';

abstract final class KuhappTheme {
  static final light = _build(KuhappColors.light, Brightness.light);
  static final dark = _build(KuhappColors.dark, Brightness.dark);

  static SystemUiOverlayStyle systemBars(Brightness brightness) {
    final icons = brightness == Brightness.dark
        ? Brightness.light
        : Brightness.dark;
    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarBrightness: brightness,
      statusBarIconBrightness: icons,
      systemNavigationBarIconBrightness: icons,
    );
  }

  static ThemeData _build(KuhappColors c, Brightness brightness) {
    return ThemeData(
      brightness: brightness,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: c.accent,
        onPrimary: c.onAccent,
        secondary: c.accent,
        onSecondary: c.onAccent,
        error: c.danger,
        onError: c.onDanger,
        surface: c.background,
        onSurface: c.ink,
        onSurfaceVariant: c.inkSoft,
        surfaceContainerHighest: c.field,
        outline: c.line,
        outlineVariant: c.line,
        scrim: c.scrim,
      ),
      extensions: [c],
      fontFamily: KuhappText.bodyFamily,
      scaffoldBackgroundColor: c.background,
      textTheme: const TextTheme(
        displaySmall: KuhappText.display,
        headlineLarge: KuhappText.screenTitle,
        headlineMedium: KuhappText.title,
        headlineSmall: KuhappText.sheetTitle,
        titleLarge: KuhappText.header,
        titleMedium: KuhappText.button,
        titleSmall: KuhappText.label,
        bodyLarge: KuhappText.body,
        bodyMedium: KuhappText.bodySmall,
        bodySmall: KuhappText.caption,
        labelLarge: KuhappText.buttonStrong,
        labelMedium: KuhappText.chip,
        labelSmall: KuhappText.badge,
      ).apply(bodyColor: c.ink, displayColor: c.ink),
      dividerTheme: DividerThemeData(color: c.line, thickness: 1, space: 1),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.accent,
        selectionColor: c.accent.withValues(alpha: 0.3),
        selectionHandleColor: c.accent,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: KuhappText.header.copyWith(color: c.ink),
        systemOverlayStyle: systemBars(brightness),
      ),
    );
  }
}
