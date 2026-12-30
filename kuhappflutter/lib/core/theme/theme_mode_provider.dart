import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuhappflutter/core/prefs/settings_store.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.read(settingsStoreProvider).themeMode;

  void set(ThemeMode mode) {
    state = mode;
    unawaited(_save(mode));
  }

  Future<void> _save(ThemeMode mode) async {
    try {
      await ref.read(settingsStoreProvider).setThemeMode(mode);
    } on Object catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'theme',
          context: ErrorDescription('while saving the theme'),
        ),
      );
    }
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
