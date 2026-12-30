import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_shape.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';

class KuhappTextField extends StatelessWidget {
  const KuhappTextField({
    required this.label,
    this.controller,
    this.focusNode,
    this.errorText,
    this.hint,
    this.enabled = true,
    this.obscureText = false,
    this.maxLines = 1,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.suffix,
    super.key,
  });

  final String label;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? errorText;
  final String? hint;
  final bool enabled;
  final bool obscureText;
  final int? maxLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    final error = errorText;
    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: KuhappShape.field,
      borderSide: BorderSide(color: color, width: width),
    );
    final resting = error == null ? border(c.line, 1) : border(c.danger, 2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: Text(label, style: KuhappText.label.copyWith(color: c.ink)),
        ),
        const SizedBox(height: 6),
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            enabled: enabled,
            obscureText: obscureText,
            maxLines: maxLines,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            textCapitalization: textCapitalization,
            autofillHints: autofillHints,
            inputFormatters: inputFormatters,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            style: KuhappText.button.copyWith(
              color: enabled ? c.ink : c.disabledText,
            ),
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: WidgetStateColor.resolveWith(
                (states) =>
                    states.contains(WidgetState.focused) ? c.card : c.field,
              ),
              hintText: hint,
              hintStyle: KuhappText.body.copyWith(color: c.inkSoft),
              constraints: const BoxConstraints(minHeight: 52),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 15,
              ),
              suffixIcon: suffix,
              border: resting,
              enabledBorder: resting,
              disabledBorder: resting,
              focusedBorder: border(error == null ? c.accent : c.danger, 2),
            ),
          ),
        ),
        if (error != null) ...[
          const SizedBox(height: 6),
          Semantics(
            liveRegion: true,
            child: Text(
              error,
              style: KuhappText.caption.copyWith(color: c.dangerText),
            ),
          ),
        ],
      ],
    );
  }
}
