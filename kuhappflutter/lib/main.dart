import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuhappflutter/app.dart';
import 'package:kuhappflutter/core/prefs/settings_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final settings = await _openSettings();
  runApp(
    ProviderScope(
      overrides: [settingsStoreProvider.overrideWithValue(settings)],
      child: const KuhappApp(),
    ),
  );
}

Future<SettingsStore> _openSettings() async {
  try {
    return await SettingsStore.open();
  } on Object catch (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stack,
        library: 'startup',
        context: ErrorDescription('while opening the settings'),
      ),
    );
    return const SettingsStore.unavailable();
  }
}
