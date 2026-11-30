import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// The animated heart area of the Check-in Analysis screen.
///
/// Three independent, endlessly looping animations run together:
///  1. dashed ring rotates clockwise: 4s, linear
///  2. heart bounces up ~6% and back: 1s each way, ease in-out
///  3. pink glow pulses (scale 1 -> 1.15 -> 1, opacity 40% -> 0% -> 40%):
///     2.5s per cycle, ease in-out
class HeartAnimation extends StatefulWidget {
  const HeartAnimation({super.key});

  static const double _boxSize = 190;
  static const double _glowSize = 176;
  static const double _ringSize = 176;
  static const double _innerRingSize = 140;
  static const double _discSize = 94;
  static const double _heartDiscSize = 66;
  static const double _heartSize = 30;

  /// Vertical bounce distance: 6% of the heart disc height.
  static const double _bounceDistance = _heartDiscSize * 0.06;

  @override
  State<HeartAnimation> createState() => _HeartAnimationState();
}

class _HeartAnimationState extends State<HeartAnimation>
    with TickerProviderStateMixin {
  late final AnimationController _ring;
  late final AnimationController _bounce;
  late final AnimationController _glow;

  late final Animation<double> _bounceCurve;
  late final Animation<double> _glowCurve;

  @override
  void initState() {
    super.initState();

    _ring = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _bounce = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _bounceCurve = CurvedAnimation(parent: _bounce, curve: Curves.easeInOut);

    // 1250ms out + 1250ms back = one 2.5s pulse cycle.
    _glow = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1250),
    )..repeat(reverse: true);
    _glowCurve = CurvedAnimation(parent: _glow, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ring.dispose();
    _bounce.dispose();
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: HeartAnimation._boxSize,
      height: HeartAnimation._boxSize,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // 3. Glow / pulse (behind everything).
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _glowCurve,
              builder: (context, child) {
                final t = _glowCurve.value;
                return Opacity(
                  opacity: 0.4 * (1 - t),
                  child: Transform.scale(scale: 1 + 0.15 * t, child: child),
                );
              },
              child: Container(
                width: HeartAnimation._glowSize,
                height: HeartAnimation._glowSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primaryPink,
                      AppColors.primaryPink.withValues(alpha: 0),
                    ],
                    stops: const [0.45, 1],
                  ),
                ),
              ),
            ),
          ),

          // Static thin inner ring.
          Container(
            width: HeartAnimation._innerRingSize,
            height: HeartAnimation._innerRingSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.softLavender, width: 1.2),
            ),
          ),

          // 1. Dashed ring, rotated around its center.
          RepaintBoundary(
            child: RotationTransition(
              turns: _ring, // 0 -> 1 turn, clockwise, linear
              child: const _DashedRing(size: HeartAnimation._ringSize),
            ),
          ),

          // White disc (static).
          Container(
            width: HeartAnimation._discSize,
            height: HeartAnimation._discSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepPink.withValues(alpha: 0.12),
                  blurRadius: 22,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Container(
              width: HeartAnimation._heartDiscSize,
              height: HeartAnimation._heartDiscSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.powderPink.withValues(alpha: 0.5),
              ),
              alignment: Alignment.center,
              // 2. Heart bounce: only the heart moves, the discs stay put.
              child: AnimatedBuilder(
                animation: _bounceCurve,
                builder: (context, child) => Transform.translate(
                  offset: Offset(
                    0,
                    -HeartAnimation._bounceDistance * (1 - _bounceCurve.value),
                  ),
                  child: child,
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  size: HeartAnimation._heartSize,
                  color: AppColors.deepPink,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Plain dashed circle (the layer that rotates).
class _DashedRing extends StatelessWidget {
  final double size;

  const _DashedRing({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: const CustomPaint(
        painter: _DashedCirclePainter(
          color: AppColors.primaryPink,
          strokeWidth: 1.6,
          dash: 6,
          gap: 5,
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dash;
  final double gap;

  const _DashedCirclePainter({
    required this.color,
    required this.strokeWidth,
    required this.dash,
    required this.gap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final radius = (size.shortestSide - strokeWidth) / 2;
    final path = Path()
      ..addOval(Rect.fromCircle(
        center: size.center(Offset.zero),
        radius: radius,
      ));

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = math.min(distance + dash, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter old) =>
      old.color != color ||
      old.strokeWidth != strokeWidth ||
      old.dash != dash ||
      old.gap != gap;
}
