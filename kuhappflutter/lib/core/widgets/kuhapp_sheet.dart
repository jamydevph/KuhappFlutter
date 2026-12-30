import 'package:flutter/material.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_shape.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';

Future<T?> showKuhappSheet<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
}) {
  final c = KuhappColors.of(context);
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    elevation: 0,
    backgroundColor: c.card,
    barrierColor: c.scrim,
    shape: RoundedRectangleBorder(
      borderRadius: KuhappShape.sheet,
      side: BorderSide(color: c.line),
    ),
    builder: (context) => KuhappSheet(title: title, child: builder(context)),
  );
}

class KuhappSheet extends StatelessWidget {
  const KuhappSheet({required this.title, required this.child, super.key});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          24,
          18,
          24,
          24 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: ShapeDecoration(
                  color: c.line,
                  shape: const StadiumBorder(),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(title, style: KuhappText.dialogTitle.copyWith(color: c.ink)),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}
