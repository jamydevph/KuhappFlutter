import 'package:flutter/material.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_shape.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';

enum KuhappButtonVariant { primary, secondary, danger, dangerOutline, text }

enum KuhappButtonSize {
  large(KuhappShape.largeButtonHeight, 28, KuhappText.buttonLarge),
  main(KuhappShape.buttonHeight, 24, KuhappText.buttonStrong),
  compact(KuhappShape.compactButtonHeight, 18, KuhappText.strong);

  const KuhappButtonSize(this.height, this.padding, this.textStyle);

  final double height;
  final double padding;
  final TextStyle textStyle;
}

class KuhappButton extends StatelessWidget {
  const KuhappButton({
    required this.label,
    required this.onPressed,
    this.variant = KuhappButtonVariant.primary,
    this.size = KuhappButtonSize.main,
    this.loading = false,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final KuhappButtonVariant variant;
  final KuhappButtonSize size;
  final bool loading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    final (background, foreground, outline) = switch (variant) {
      KuhappButtonVariant.primary => (c.accent, c.onAccent, null),
      KuhappButtonVariant.secondary => (Colors.transparent, c.ink, c.ink),
      KuhappButtonVariant.danger => (c.danger, c.onDanger, null),
      KuhappButtonVariant.dangerOutline => (
        Colors.transparent,
        c.dangerText,
        c.danger,
      ),
      KuhappButtonVariant.text => (Colors.transparent, c.ink, null),
    };
    final filled = background != Colors.transparent;
    final enabled = onPressed != null || loading;

    return TextButton(
      onPressed: loading ? null : onPressed,
      style: ButtonStyle(
        minimumSize: WidgetStatePropertyAll(
          Size(KuhappShape.touchTarget, size.height),
        ),
        padding: WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: size.padding, vertical: 8),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.standard,
        elevation: const WidgetStatePropertyAll(0),
        textStyle: WidgetStatePropertyAll(
          variant == KuhappButtonVariant.text
              ? KuhappText.buttonSmall
              : size.textStyle,
        ),
        backgroundColor: WidgetStatePropertyAll(
          enabled || !filled ? background : c.field,
        ),
        foregroundColor: WidgetStatePropertyAll(
          enabled ? foreground : c.disabledText,
        ),
        overlayColor: WidgetStatePropertyAll(foreground.withValues(alpha: 0.1)),
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        side: outline == null
            ? null
            : WidgetStatePropertyAll(
                BorderSide(color: enabled ? outline : c.line),
              ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (loading) ...[
            SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: foreground,
              ),
            ),
            const SizedBox(width: 10),
          ] else if (icon != null) ...[
            Icon(icon, size: 20, color: enabled ? foreground : c.disabledText),
            const SizedBox(width: 8),
          ],
          Flexible(child: Text(label, textAlign: TextAlign.center)),
        ],
      ),
    );
  }
}
