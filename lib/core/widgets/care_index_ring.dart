import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Кольцо индекса заботы с процентом в центре.
///
/// Заполнение анимируется при появлении, если система не просит
/// отключить анимации.
class CareIndexRing extends StatelessWidget {
  const CareIndexRing({
    super.key,
    required this.percent,
    required this.semanticsLabel,
    this.size = 96,
    this.strokeWidth = 10,
    required this.trackColor,
    this.color,
    this.gradient,
    this.textStyle,
  }) : assert(color != null || gradient != null);

  final int percent;
  final String semanticsLabel;
  final double size;
  final double strokeWidth;
  final Color trackColor;
  final Color? color;
  final Gradient? gradient;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final animate = !MediaQuery.disableAnimationsOf(context);
    final target = percent.clamp(0, 100) / 100;

    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: animate ? 0 : target, end: target),
          duration: animate
              ? const Duration(milliseconds: 1800)
              : Duration.zero,
          curve: const Cubic(0.2, 0.8, 0.2, 1),
          builder: (context, value, child) => CustomPaint(
            painter: _RingPainter(
              progress: value,
              strokeWidth: strokeWidth,
              trackColor: trackColor,
              color: color,
              gradient: gradient,
            ),
            child: child,
          ),
          child: Center(
            child: Text(
              '$percent%',
              style:
                  textStyle ??
                  TextStyle(fontSize: size * 0.24, fontWeight: FontWeight.w800),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.trackColor,
    this.color,
    this.gradient,
  });

  final double progress;
  final double strokeWidth;
  final Color trackColor;
  final Color? color;
  final Gradient? gradient;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = trackColor;
    canvas.drawOval(rect, track);

    if (progress <= 0) return;
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    if (gradient != null) {
      arc.shader = gradient!.createShader(rect);
    } else {
      arc.color = color!;
    }
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress ||
      old.strokeWidth != strokeWidth ||
      old.trackColor != trackColor ||
      old.color != color ||
      old.gradient != gradient;
}
