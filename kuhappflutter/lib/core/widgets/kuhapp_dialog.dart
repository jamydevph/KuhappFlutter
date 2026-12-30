import 'package:flutter/material.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_shape.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_button.dart';

Future<bool> showKuhappConfirm(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  String cancelLabel = 'Cancel',
  bool destructive = false,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    barrierColor: KuhappColors.of(context).scrim,
    builder: (_) => KuhappDialog(
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      destructive: destructive,
    ),
  );
  return confirmed ?? false;
}

class KuhappDialog extends StatelessWidget {
  const KuhappDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    this.cancelLabel = 'Cancel',
    this.destructive = false,
    super.key,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final String cancelLabel;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420),
        decoration: BoxDecoration(
          color: c.card,
          borderRadius: KuhappShape.dialog,
          border: Border.all(color: c.line),
          boxShadow: KuhappShape.dialogShadow,
        ),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: KuhappText.header.copyWith(color: c.ink)),
              const SizedBox(height: 10),
              Text(
                message,
                style: KuhappText.bodySmall.copyWith(
                  color: c.inkSoft,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                runSpacing: 8,
                children: [
                  KuhappButton(
                    label: cancelLabel,
                    variant: KuhappButtonVariant.text,
                    size: KuhappButtonSize.compact,
                    onPressed: () => Navigator.of(context).pop(false),
                  ),
                  KuhappButton(
                    label: confirmLabel,
                    variant: destructive
                        ? KuhappButtonVariant.danger
                        : KuhappButtonVariant.primary,
                    size: KuhappButtonSize.compact,
                    onPressed: () => Navigator.of(context).pop(true),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
