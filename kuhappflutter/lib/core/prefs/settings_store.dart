import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStore {
  const SettingsStore._(this._preferences);

  const SettingsStore.unavailable() : _preferences = null;

  static const _themeModeKey = 'theme_mode';

  final SharedPreferencesWithCache? _preferences;

  static Future<SettingsStore> open() async => SettingsStore._(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_themeModeKey},
      ),
    ),
  );

  ThemeMode get themeMode => switch (_preferences?.getString(_themeModeKey)) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  Future<void> setThemeMode(ThemeMode mode) async {
    await _preferences?.setString(_themeModeKey, switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'auto',
    });
  }
}

final settingsStoreProvider = Provider<SettingsStore>(
  (ref) => const SettingsStore.unavailable(),
);
