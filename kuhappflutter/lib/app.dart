import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuhappflutter/core/theme/app_theme.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';
import 'package:kuhappflutter/core/theme/theme_mode_provider.dart';
import 'package:kuhappflutter/debug/token_preview_page.dart';

class KuhappApp extends ConsumerWidget {
  const KuhappApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Kuhapp',
      debugShowCheckedModeBanner: false,
      theme: KuhappTheme.light,
      darkTheme: KuhappTheme.dark,
      themeMode: ref.watch(themeModeProvider),
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: KuhappTheme.systemBars(Theme.of(context).brightness),
        child: child!,
      ),
      home: kDebugMode
          ? const TokenPreviewPage()
          : const Scaffold(
              body: Center(child: Text('Kuhapp', style: KuhappText.appName)),
            ),
    );
  }
}
