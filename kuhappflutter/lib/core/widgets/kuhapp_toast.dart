import 'package:flutter/material.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_shape.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';

enum KuhappToastTone { neutral, success, warning, error }

abstract final class KuhappToast {
  static const _shortStay = Duration(seconds: 4);
  static const _untilDismissed = Duration(days: 1);

  static void show(
    BuildContext context,
    String message, {
    KuhappToastTone tone = KuhappToastTone.neutral,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    final c = KuhappColors.of(context);
    messenger
      ..clearSnackBars()
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          clipBehavior: Clip.none,
          padding: EdgeInsets.zero,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          duration: tone == KuhappToastTone.error
              ? _untilDismissed
              : _shortStay,
          content: _ToastBody(
            colors: c,
            message: message,
            tone: tone,
            actionLabel: actionLabel,
            onAction: onAction,
            onDismiss: messenger.hideCurrentSnackBar,
          ),
        ),
      );
  }

  static void hide(BuildContext context) =>
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
}

class _ToastBody extends StatelessWidget {
  const _ToastBody({
    required this.colors,
    required this.message,
    required this.tone,
    required this.actionLabel,
    required this.onAction,
    required this.onDismiss,
  });

  final KuhappColors colors;
  final String message;
  final KuhappToastTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final dot = switch (tone) {
      KuhappToastTone.neutral => colors.toastInk,
      KuhappToastTone.success => colors.toastSuccess,
      KuhappToastTone.warning => colors.toastWarning,
      KuhappToastTone.error => colors.toastDanger,
    };
    final label = actionLabel;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onDismiss,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.toast,
          borderRadius: KuhappShape.banner,
          boxShadow: KuhappShape.toastShadow,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: [
              const SizedBox(width: 16),
              DecoratedBox(
                decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
                child: const SizedBox.square(dimension: 10),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    message,
                    style: KuhappText.bodySmall.copyWith(
                      color: colors.toastInk,
                    ),
                  ),
                ),
              ),
              if (label != null)
                TextButton(
                  onPressed: () {
                    onDismiss();
                    onAction?.call();
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: colors.toastAction,
                    minimumSize: const Size.square(KuhappShape.touchTarget),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    textStyle: KuhappText.strong,
                  ),
                  child: Text(label),
                )
              else
                const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }
}
