import 'package:flutter/material.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_shape.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';

enum KuhappBannerTone { info, warning, danger }

class KuhappBanner extends StatelessWidget {
  const KuhappBanner({
    required this.message,
    this.tone = KuhappBannerTone.info,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String message;
  final KuhappBannerTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    final (background, ink, mark) = switch (tone) {
      KuhappBannerTone.info => (c.infoSurface, c.infoInk, 'i'),
      KuhappBannerTone.warning => (c.warningSurface, c.warningInk, '!'),
      KuhappBannerTone.danger => (c.dangerSurface, c.dangerInk, '!'),
    };
    final label = actionLabel;

    return Semantics(
      container: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: KuhappShape.banner,
          boxShadow: KuhappShape.bannerShadow,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: KuhappShape.touchTarget),
          child: Row(
            children: [
              const SizedBox(width: 14),
              ExcludeSemantics(
                child: Text(
                  mark,
                  style: KuhappText.strongSmall.copyWith(color: ink),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    message,
                    style: KuhappText.meta.copyWith(color: ink, height: 1.35),
                  ),
                ),
              ),
              if (label != null)
                TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    foregroundColor: ink,
                    minimumSize: const Size.square(KuhappShape.touchTarget),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    textStyle: KuhappText.strongSmall.copyWith(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  child: Text(label),
                )
              else
                const SizedBox(width: 14),
            ],
          ),
        ),
      ),
    );
  }
}
