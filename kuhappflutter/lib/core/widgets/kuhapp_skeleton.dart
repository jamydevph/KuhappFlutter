import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_shape.dart';

class KuhappSkeleton extends StatefulWidget {
  const KuhappSkeleton({
    required this.child,
    this.delay = const Duration(milliseconds: 300),
    super.key,
  });

  final Widget child;
  final Duration delay;

  @override
  State<KuhappSkeleton> createState() => _KuhappSkeletonState();
}

class _KuhappSkeletonState extends State<KuhappSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmer = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  late final Timer _delay;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _delay = Timer(widget.delay, () => setState(() => _visible = true));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _shimmer
        ..stop()
        ..value = 0;
    } else if (!_shimmer.isAnimating) {
      unawaited(_shimmer.repeat());
    }
  }

  @override
  void dispose() {
    _delay.cancel();
    _shimmer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading',
      child: ExcludeSemantics(
        child: Visibility.maintain(
          visible: _visible,
          child: _ShimmerScope(animation: _shimmer, child: widget.child),
        ),
      ),
    );
  }
}

class _ShimmerScope extends InheritedWidget {
  const _ShimmerScope({required this.animation, required super.child});

  final Animation<double> animation;

  static Animation<double> of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_ShimmerScope>()?.animation ??
      kAlwaysDismissedAnimation;

  @override
  bool updateShouldNotify(_ShimmerScope oldWidget) =>
      animation != oldWidget.animation;
}

class SkeletonBox extends StatelessWidget {
  const SkeletonBox({this.width, this.height, this.radius = 0, super.key});

  final double? width;
  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    final highlight = Color.lerp(c.skeleton, c.background, 0.6)!;
    return AnimatedBuilder(
      animation: _ShimmerScope.of(context),
      builder: (context, _) {
        final x = _ShimmerScope.of(context).value * 4 - 2;
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: Alignment(x - 1, 0),
              end: Alignment(x + 1, 0),
              colors: [c.skeleton, highlight, c.skeleton],
            ),
          ),
        );
      },
    );
  }
}

class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: KuhappShape.card,
        border: Border.all(color: c.line),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SkeletonBox(height: 96),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.7,
                  child: SkeletonBox(height: 16, radius: 8),
                ),
                SizedBox(height: 10),
                FractionallySizedBox(
                  widthFactor: 0.45,
                  child: SkeletonBox(height: 12, radius: 6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SkeletonTileRow extends StatelessWidget {
  const SkeletonTileRow({this.columns = 3, super.key});

  final int columns;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: KuhappShape.tileGap,
      children: [
        for (var i = 0; i < columns; i++)
          const Expanded(
            child: AspectRatio(aspectRatio: 1, child: SkeletonBox()),
          ),
      ],
    );
  }
}
