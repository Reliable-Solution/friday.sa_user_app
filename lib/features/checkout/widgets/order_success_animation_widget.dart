import 'dart:math' as math;
import 'package:flutter/material.dart';

class OrderSuccessAnimationWidget extends StatefulWidget {
  const OrderSuccessAnimationWidget({
    super.key,
    this.size = 130,
    this.isDialog = false,
  });

  final double size;
  final bool isDialog;

  @override
  State<OrderSuccessAnimationWidget> createState() =>
      _OrderSuccessAnimationWidgetState();
}

class _OrderSuccessAnimationWidgetState
    extends State<OrderSuccessAnimationWidget>
    with TickerProviderStateMixin {
  // 1. Entrance & Pop Controller
  late AnimationController _entranceController;
  late Animation<double> _badgeScaleAnimation;
  late Animation<double> _checkProgressAnimation;
  late Animation<double> _burstProgressAnimation;
  late Animation<double> _rippleProgressAnimation;

  // 2. Continuous Ambient Animation (Shine & Floating Particles)
  late AnimationController _ambientController;
  late AnimationController _shineController;

  @override
  void initState() {
    super.initState();

    // Entrance Animation (1600ms total sequence)
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    // Badge pops in with elastic bounce
    _badgeScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.45, curve: Curves.elasticOut),
      ),
    );

    // Concentric Ripples expand outward
    _rippleProgressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.15, 0.70, curve: Curves.easeOutCubic),
      ),
    );

    // Confetti & Ribbons burst outward
    _burstProgressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.20, 0.85, curve: Curves.easeOutCubic),
      ),
    );

    // Fluid Checkmark draws from start to end
    _checkProgressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.35, 0.80, curve: Curves.easeInOutCubic),
      ),
    );

    // Ambient floating particles loop (3.5s)
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    )..repeat();

    // Light Sheen / Shimmer sweep across badge (every 2.8s)
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat();

    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _ambientController.dispose();
    _shineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).primaryColor;
    final double s = widget.isDialog ? widget.size * 0.75 : widget.size;
    final double boxSize = s * 1.8;

    return Center(
      child: SizedBox(
        width: boxSize,
        height: boxSize,
        child: AnimatedBuilder(
          animation: Listenable.merge([
            _entranceController,
            _ambientController,
            _shineController,
          ]),
          builder: (context, child) {
            final double breathe = _entranceController.isCompleted
                ? math.sin(_ambientController.value * 2 * math.pi) * 0.02
                : 0.0;

            return Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // 1. Pulsing Concentric Green Waves / Ripples
                CustomPaint(
                  size: Size(boxSize, boxSize),
                  painter: _ConcentricWavesPainter(
                    progress: _rippleProgressAnimation.value,
                    themeColor: themeColor,
                  ),
                ),

                // 2. Confetti & Celebration Ribbon Burst (Floating stars, circles, ribbons)
                CustomPaint(
                  size: Size(boxSize, boxSize),
                  painter: _CelebrationBurstPainter(
                    burstProgress: _burstProgressAnimation.value,
                    ambientProgress: _ambientController.value,
                    themeColor: themeColor,
                  ),
                ),

                // 3. Rotating Orbital Sparkle Ring
                CustomPaint(
                  size: Size(s * 1.35, s * 1.35),
                  painter: _OrbitalRingPainter(
                    angle: _ambientController.value * 2 * math.pi,
                    opacity: _badgeScaleAnimation.value.clamp(0.0, 1.0),
                    themeColor: themeColor,
                  ),
                ),

                // 4. Hero 3D Glossy Emerald Badge with Drop Shadow
                Transform.scale(
                  scale: (_badgeScaleAnimation.value + breathe).clamp(0.0, 1.3),
                  child: Container(
                    width: s,
                    height: s,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFF00E676), // Bright neon mint highlight
                          themeColor, // Brand vibrant green
                          Color.lerp(themeColor, const Color(0xFF003810), 0.35)!, // Deep emerald base
                        ],
                        stops: const [0.0, 0.55, 1.0],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: themeColor.withValues(alpha: 0.40),
                          blurRadius: s * 0.28,
                          spreadRadius: s * 0.04,
                          offset: Offset(0, s * 0.09),
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: s * 0.15,
                          offset: Offset(0, s * 0.04),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // 3D Glass Top Highlight Arc
                          Positioned(
                            top: -s * 0.25,
                            left: s * 0.1,
                            child: Container(
                              width: s * 0.8,
                              height: s * 0.65,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    Colors.white.withValues(alpha: 0.45),
                                    Colors.white.withValues(alpha: 0.0),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Dynamic Light Sheen / Shimmer Sweep
                          CustomPaint(
                            size: Size(s, s),
                            painter: _ShineSweepPainter(
                              progress: _shineController.value,
                            ),
                          ),

                          // Crisp Calibrated White Checkmark
                          CustomPaint(
                            size: Size(s, s),
                            painter: _FluidCheckmarkPainter(
                              progress: _checkProgressAnimation.value,
                              strokeWidth: s * 0.088,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Paints expanding concentric waves radiating from the badge center
class _ConcentricWavesPainter extends CustomPainter {
  _ConcentricWavesPainter({
    required this.progress,
    required this.themeColor,
  });

  final double progress;
  final Color themeColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0.01 || progress >= 0.99) return;

    final Offset center = Offset(size.width / 2, size.height / 2);
    final double maxRadius = size.width * 0.45;

    // Wave 1
    final double r1 = maxRadius * progress;
    final double op1 = (1.0 - progress).clamp(0.0, 0.45);
    final Paint p1 = Paint()
      ..color = themeColor.withValues(alpha: op1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;
    canvas.drawCircle(center, r1, p1);

    // Wave 2 (delayed offset)
    if (progress > 0.2) {
      final double t2 = (progress - 0.2) / 0.8;
      final double r2 = maxRadius * t2;
      final double op2 = (1.0 - t2).clamp(0.0, 0.35);
      final Paint p2 = Paint()
        ..color = themeColor.withValues(alpha: op2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;
      canvas.drawCircle(center, r2, p2);
    }
  }

  @override
  bool shouldRepaint(covariant _ConcentricWavesPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Paints animated fluid stroke checkmark
class _FluidCheckmarkPainter extends CustomPainter {
  _FluidCheckmarkPainter({
    required this.progress,
    required this.strokeWidth,
  });

  final double progress;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0.01) return;

    final double w = size.width;
    final double h = size.height;

    // Golden ratio checkmark geometry
    final Path fullPath = Path()
      ..moveTo(w * 0.27, h * 0.51)
      ..lineTo(w * 0.44, h * 0.68)
      ..lineTo(w * 0.74, h * 0.34);

    final Path drawnPath = Path();
    for (final metric in fullPath.computeMetrics()) {
      drawnPath.addPath(
        metric.extractPath(0.0, metric.length * progress),
        Offset.zero,
      );
    }

    // Subtle drop shadow for checkmark depth
    final Paint shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(drawnPath.shift(const Offset(0, 2)), shadowPaint);

    // Crisp white checkmark
    final Paint paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(drawnPath, paint);
  }

  @override
  bool shouldRepaint(covariant _FluidCheckmarkPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.strokeWidth != strokeWidth;
}

/// Paints a sweeping diagonal gloss shine across the badge
class _ShineSweepPainter extends CustomPainter {
  _ShineSweepPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress < 0.25 || progress > 0.75) return;

    final double t = (progress - 0.25) / 0.5; // Normalized 0.0 -> 1.0
    final double x = size.width * (t * 2.2 - 0.6);

    final Paint paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.0),
          Colors.white.withValues(alpha: 0.28),
          Colors.white.withValues(alpha: 0.0),
        ],
        stops: const [0.35, 0.50, 0.65],
      ).createShader(Rect.fromLTWH(x, 0, size.width * 0.6, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant _ShineSweepPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Paints an orbital dotted ring around the badge
class _OrbitalRingPainter extends CustomPainter {
  _OrbitalRingPainter({
    required this.angle,
    required this.opacity,
    required this.themeColor,
  });

  final double angle;
  final double opacity;
  final Color themeColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0.01) return;

    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = size.width * 0.48;
    const int dotCount = 10;

    for (int i = 0; i < dotCount; i++) {
      final double a = angle + (i * 2 * math.pi / dotCount);
      final double x = center.dx + math.cos(a) * radius;
      final double y = center.dy + math.sin(a) * radius;
      final double dotRadius = (i % 2 == 0 ? 2.5 : 1.5);

      final Paint p = Paint()
        ..color = (i % 2 == 0 ? themeColor : const Color(0xFFFFC107))
            .withValues(alpha: opacity * (i % 2 == 0 ? 0.65 : 0.45))
        ..style = PaintingStyle.fill;

      canvas.drawCircle(Offset(x, y), dotRadius, p);
    }
  }

  @override
  bool shouldRepaint(covariant _OrbitalRingPainter oldDelegate) =>
      oldDelegate.angle != angle || oldDelegate.opacity != opacity;
}

/// Celebration burst particles: stars, ribbons, and dots
class _CelebrationBurstPainter extends CustomPainter {
  _CelebrationBurstPainter({
    required this.burstProgress,
    required this.ambientProgress,
    required this.themeColor,
  });

  final double burstProgress;
  final double ambientProgress;
  final Color themeColor;

  static final List<_ConfettiItem> _items = [
    // Top-left
    _ConfettiItem(angle: 3.8, distRatio: 0.85, size: 5.5, color: const Color(0xFFFFC107), type: _Type.star),
    _ConfettiItem(angle: 4.3, distRatio: 0.72, size: 4.0, color: const Color(0xFF00E676), type: _Type.circle),
    _ConfettiItem(angle: 4.8, distRatio: 0.90, size: 7.0, color: const Color(0xFFFF9800), type: _Type.ribbon),

    // Top-right
    _ConfettiItem(angle: 5.2, distRatio: 0.75, size: 3.5, color: const Color(0xFF26A69A), type: _Type.circle),
    _ConfettiItem(angle: 5.6, distRatio: 0.92, size: 6.0, color: const Color(0xFFFFD54F), type: _Type.star),
    _ConfettiItem(angle: 6.0, distRatio: 0.82, size: 6.5, color: const Color(0xFF4CAF50), type: _Type.ribbon),

    // Bottom-right
    _ConfettiItem(angle: 0.4, distRatio: 0.88, size: 5.0, color: const Color(0xFFFFB300), type: _Type.star),
    _ConfettiItem(angle: 0.9, distRatio: 0.70, size: 4.0, color: const Color(0xFF4DD0E1), type: _Type.circle),
    _ConfettiItem(angle: 1.4, distRatio: 0.95, size: 7.0, color: const Color(0xFFFF5722), type: _Type.ribbon),

    // Bottom-left
    _ConfettiItem(angle: 1.9, distRatio: 0.76, size: 3.5, color: const Color(0xFF81C784), type: _Type.circle),
    _ConfettiItem(angle: 2.4, distRatio: 0.90, size: 5.5, color: const Color(0xFFFFC107), type: _Type.star),
    _ConfettiItem(angle: 2.9, distRatio: 0.84, size: 6.5, color: const Color(0xFF00E676), type: _Type.ribbon),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (burstProgress <= 0.05) return;

    final Offset center = Offset(size.width / 2, size.height / 2);
    final double maxRadius = size.width * 0.48;

    for (int i = 0; i < _items.length; i++) {
      final item = _items[i];
      // Burst out with cubic ease, then gently hover/float
      final double distance = maxRadius * item.distRatio * burstProgress;
      final double floatOffset = math.sin((ambientProgress * 2 * math.pi) + i) * 4.0;

      final double x = center.dx + math.cos(item.angle) * distance;
      final double y = center.dy + math.sin(item.angle) * distance + floatOffset;

      final double opacity = (burstProgress < 0.7 ? burstProgress / 0.7 : 1.0 - (burstProgress - 0.7) * 0.5)
          .clamp(0.2, 1.0);

      final Paint paint = Paint()
        ..color = item.color.withValues(alpha: opacity)
        ..style = PaintingStyle.fill;

      switch (item.type) {
        case _Type.star:
          _drawStar(canvas, Offset(x, y), item.size, paint);
          break;
        case _Type.circle:
          canvas.drawCircle(Offset(x, y), item.size / 2, paint);
          break;
        case _Type.ribbon:
          canvas.save();
          canvas.translate(x, y);
          canvas.rotate(item.angle + ambientProgress * math.pi);
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset.zero, width: item.size * 1.5, height: item.size * 0.6),
              const Radius.circular(2),
            ),
            paint,
          );
          canvas.restore();
          break;
      }
    }
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final Path path = Path();
    final double inner = radius * 0.35;
    for (int i = 0; i < 8; i++) {
      final double r = i.isEven ? radius : inner;
      final double a = i * math.pi / 4;
      final double px = center.dx + math.cos(a) * r;
      final double py = center.dy + math.sin(a) * r;
      if (i == 0) {
        path.moveTo(px, py);
      } else {
        path.lineTo(px, py);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _CelebrationBurstPainter oldDelegate) =>
      oldDelegate.burstProgress != burstProgress ||
      oldDelegate.ambientProgress != ambientProgress;
}

enum _Type { star, circle, ribbon }

class _ConfettiItem {
  _ConfettiItem({
    required this.angle,
    required this.distRatio,
    required this.size,
    required this.color,
    required this.type,
  });

  final double angle;
  final double distRatio;
  final double size;
  final Color color;
  final _Type type;
}
