import 'package:flutter/material.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';

class KuhappStateView extends StatelessWidget {
  const KuhappStateView.empty({
    required this.title,
    required this.message,
    required IconData this.icon,
    this.actions = const [],
    this.compact = false,
    super.key,
  });

  const KuhappStateView.error({
    required this.title,
    required this.message,
    this.actions = const [],
    this.compact = false,
    super.key,
  }) : icon = null;

  final String title;
  final String message;
  final IconData? icon;
  final List<Widget> actions;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    final icon = this.icon;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Container(
                width: compact ? 64 : 72,
                height: compact ? 64 : 72,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: icon == null ? c.dangerSurface : c.field,
                  shape: BoxShape.circle,
                ),
                child: icon == null
                    ? Text(
                        '!',
                        textScaler: TextScaler.noScaling,
                        style: KuhappText.appName.copyWith(color: c.dangerText),
                      )
                    : Icon(icon, size: 28, color: c.accentText),
              ),
            ),
            SizedBox(height: compact ? 10 : 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: (compact ? KuhappText.stateTitle : KuhappText.sheetTitle)
                  .copyWith(color: c.ink),
            ),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: (compact ? KuhappText.meta : KuhappText.bodySmall)
                  .copyWith(color: c.inkSoft, height: 1.45),
            ),
            if (actions.isNotEmpty) const SizedBox(height: 8),
            for (final action in actions) ...[
              const SizedBox(height: 8),
              action,
            ],
          ],
        ),
      ),
    );
  }
}
