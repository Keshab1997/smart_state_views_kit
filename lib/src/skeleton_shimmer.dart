import 'package:flutter/material.dart';

import 'state_view_strings.dart';

/// Rounded placeholder block using the active [ColorScheme].
class SmartSkeletonBone extends StatelessWidget {
  const SmartSkeletonBone({
    super.key,
    this.width,
    this.height = 14,
    this.borderRadius = 8,
    this.isCircle = false,
  });

  final double? width;
  final double height;
  final double borderRadius;
  final bool isCircle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final effectiveWidth = isCircle ? height : width;
    return Container(
      width: effectiveWidth,
      height: height,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircle ? null : BorderRadius.circular(borderRadius),
      ),
    );
  }
}

/// Applies a theme-driven shimmer sweep over skeleton children.
///
/// Automatically pauses infinite ticker repetition under `flutter test`
/// (`TestWidgetsFlutterBinding`) unless [forceAnimationInTests] is `true`,
/// preventing `tester.pumpAndSettle()` hangs in consumer app tests.
class SmartShimmerEffect extends StatefulWidget {
  const SmartShimmerEffect({
    super.key,
    required this.child,
    this.enabled = true,
    this.forceAnimationInTests = false,
    this.period = const Duration(milliseconds: 1350),
  });

  final Widget child;
  final bool enabled;
  final bool forceAnimationInTests;
  final Duration period;

  @override
  State<SmartShimmerEffect> createState() => _SmartShimmerEffectState();
}

class _SmartShimmerEffectState extends State<SmartShimmerEffect>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  bool _shouldAnimate(BuildContext context) {
    if (!widget.enabled) return false;
    final mediaDisable = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (mediaDisable) return false;
    if (!widget.forceAnimationInTests) {
      final bindingName = WidgetsBinding.instance.runtimeType.toString();
      if (bindingName.contains('TestWidgetsFlutterBinding') ||
          bindingName.contains('AutomatedTestWidgetsFlutterBinding')) {
        return false;
      }
    }
    return true;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncController();
  }

  @override
  void didUpdateWidget(covariant SmartShimmerEffect oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncController();
  }

  void _syncController() {
    if (_shouldAnimate(context)) {
      _controller ??= AnimationController(
        vsync: this,
        duration: widget.period,
      )..repeat();
    } else {
      _controller?.dispose();
      _controller = null;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = _controller;
    if (ctrl == null) {
      return widget.child;
    }
    final scheme = Theme.of(context).colorScheme;
    final baseColor = scheme.surfaceContainerHighest;
    final highlightColor = scheme.surfaceContainerLow;

    return AnimatedBuilder(
      animation: ctrl,
      child: widget.child,
      builder: (context, child) {
        final slide = (ctrl.value * 2.0) - 1.0;
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(slide - 1.0, -0.2),
              end: Alignment(slide + 1.0, 0.2),
              colors: <Color>[baseColor, highlightColor, baseColor],
              stops: const <double>[0.15, 0.5, 0.85],
            ).createShader(bounds);
          },
          child: child,
        );
      },
    );
  }
}

/// Ready-to-drop skeleton card list for loading screens.
class SmartSkeletonList extends StatelessWidget {
  const SmartSkeletonList({
    super.key,
    this.itemCount = 5,
    this.showLeadingAvatar = true,
    this.subtitleLines = 2,
    this.showTrailingChip = true,
    this.animate = true,
    this.forceAnimationInTests = false,
    this.padding = const EdgeInsets.all(16),
    this.strings = const StateViewStrings.en(),
  });

  final int itemCount;
  final bool showLeadingAvatar;
  final int subtitleLines;
  final bool showTrailingChip;
  final bool animate;
  final bool forceAnimationInTests;
  final EdgeInsetsGeometry padding;
  final StateViewStrings strings;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cards = Column(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(itemCount, (index) {
        return Padding(
          padding: EdgeInsets.only(bottom: index == itemCount - 1 ? 0 : 12),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (showLeadingAvatar) ...<Widget>[
                  const SmartSkeletonBone(height: 44, isCircle: true),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const FractionallySizedBox(
                        widthFactor: 0.62,
                        child: SmartSkeletonBone(height: 15),
                      ),
                      for (int line = 0;
                          line < subtitleLines;
                          line++) ...<Widget>[
                        const SizedBox(height: 8),
                        FractionallySizedBox(
                          widthFactor: line == subtitleLines - 1 ? 0.45 : 0.88,
                          child: const SmartSkeletonBone(height: 11),
                        ),
                      ],
                    ],
                  ),
                ),
                if (showTrailingChip) ...<Widget>[
                  const SizedBox(width: 12),
                  const SmartSkeletonBone(
                    width: 52,
                    height: 24,
                    borderRadius: 12,
                  ),
                ],
              ],
            ),
          ),
        );
      }),
    );

    return Semantics(
      label: strings.loadingSemanticLabel,
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: padding,
        child: SmartShimmerEffect(
          enabled: animate,
          forceAnimationInTests: forceAnimationInTests,
          child: cards,
        ),
      ),
    );
  }
}
