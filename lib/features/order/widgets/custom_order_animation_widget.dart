import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';

class CustomOrderAnimationWidget extends StatefulWidget {
  const CustomOrderAnimationWidget({
    super.key,
    required this.orderStatus,
    this.moduleType,
  });
  final String orderStatus;
  final String? moduleType;

  @override
  State<CustomOrderAnimationWidget> createState() =>
      _CustomOrderAnimationWidgetState();
}

class _CustomOrderAnimationWidgetState extends State<CustomOrderAnimationWidget>
    with TickerProviderStateMixin {
  late AnimationController _driveController;
  late AnimationController _bounceController;
  late AnimationController _roadController;

  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();

    // Road & speed lines scrolling controller
    _roadController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();

    // Scooter driving suspension bounce
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    )..repeat(reverse: true);

    _bounceAnimation = Tween<double>(begin: -2.0, end: 2.0).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOutSine),
    );

    // Subtle horizontal sway
    _driveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _roadController.dispose();
    _bounceController.dispose();
    _driveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final bool isLtr = Get.isRegistered<LocalizationController>()
        ? Get.find<LocalizationController>().isLtr
        : Directionality.of(context) == TextDirection.ltr;

    return Container(
      height: 125,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Moving Road Dash Lines & Motion Trails
          AnimatedBuilder(
            animation: _roadController,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(280, 120),
                painter: _RoadAndSpeedLinesPainter(
                  progress: _roadController.value,
                  themeColor: primaryColor,
                  isLtr: isLtr,
                ),
              );
            },
          ),

          // 2. Animated Friday.sa Delivery Rider Scooter
          AnimatedBuilder(
            animation: _bounceAnimation,
            builder: (context, child) {
              final double sway = math.sin(_driveController.value * math.pi) * 3;
              return Transform.translate(
                offset: Offset(
                  isLtr ? sway : -sway,
                  _bounceAnimation.value,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    // Custom Vector Scooter with Friday.sa Green Delivery Box
                    CustomPaint(
                      size: const Size(140, 84),
                      painter: _DeliveryScooterPainter(
                        themeColor: primaryColor,
                        wheelRotation: _roadController.value * 2 * math.pi,
                        isLtr: isLtr,
                      ),
                    ),

                    // Crisp White Friday.sa Logo on Delivery Box (un-mirrored text)
                    Positioned(
                      left: isLtr ? 12 : null,
                      right: isLtr ? null : 12,
                      top: 18,
                      child: SizedBox(
                        width: 46,
                        height: 24,
                        child: Image.asset(
                          'assets/image/friday_logo_white.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// Custom Painter for Friday.sa Delivery Scooter with Rider & Rotating Wheels
class _DeliveryScooterPainter extends CustomPainter {
  _DeliveryScooterPainter({
    required this.themeColor,
    required this.wheelRotation,
    required this.isLtr,
  });

  final Color themeColor;
  final double wheelRotation;
  final bool isLtr;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    if (!isLtr) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }

    // 1. Back Delivery Box (Friday.sa Green Box)
    final boxRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(10, 10, 50, 44),
      const Radius.circular(8),
    );
    final boxPaint =
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              themeColor.withValues(alpha: 0.95),
              themeColor,
              Color.lerp(themeColor, Colors.black, 0.2)!,
            ],
          ).createShader(const Rect.fromLTWH(10, 10, 50, 44));
    canvas.drawRRect(boxRect, boxPaint);

    // Box border highlight
    final boxBorderPaint =
        Paint()
          ..color = Colors.white.withValues(alpha: 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4;
    canvas.drawRRect(boxRect, boxBorderPaint);

    // 2. Scooter Body / Chassis (Theme Green & Slate Grey)
    final bodyPath =
        Path()
          ..moveTo(36, 54)
          ..lineTo(76, 54)
          ..lineTo(88, 38)
          ..lineTo(98, 38)
          ..lineTo(102, 58)
          ..lineTo(82, 60)
          ..lineTo(36, 60)
          ..close();

    final bodyPaint =
        Paint()
          ..color = themeColor
          ..style = PaintingStyle.fill;
    canvas.drawPath(bodyPath, bodyPaint);

    // Scooter Front Shield
    final shieldPath =
        Path()
          ..moveTo(82, 60)
          ..lineTo(92, 26)
          ..lineTo(100, 26)
          ..lineTo(96, 60)
          ..close();
    final shieldPaint =
        Paint()
          ..color = Color.lerp(themeColor, Colors.white, 0.2)!
          ..style = PaintingStyle.fill;
    canvas.drawPath(shieldPath, shieldPaint);

    // Headlight (Yellow/White glow)
    final lightPaint =
        Paint()
          ..color = const Color(0xFFFFD54F)
          ..style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(99, 31), 3.5, lightPaint);

    // Handlebar
    final handlePaint =
        Paint()
          ..color = const Color(0xFF374151)
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;
    canvas.drawLine(const Offset(92, 26), const Offset(86, 18), handlePaint);
    canvas.drawCircle(
      const Offset(84, 17),
      2.5,
      Paint()..color = const Color(0xFF1F2937),
    );

    // 3. Rider Helmet & Torso
    final helmetPaint =
        Paint()
          ..color = themeColor
          ..style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(68, 12), 9, helmetPaint);

    // Helmet Visor
    final visorPaint =
        Paint()
          ..color = const Color(0xFF1F2937)
          ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(71, 10, 8, 5.5),
        const Radius.circular(2),
      ),
      visorPaint,
    );

    // Rider Jacket / Body
    final jacketPath =
        Path()
          ..moveTo(62, 20)
          ..lineTo(75, 20)
          ..lineTo(79, 42)
          ..lineTo(60, 42)
          ..close();
    final jacketPaint =
        Paint()
          ..color = const Color(0xFF1F2937)
          ..style = PaintingStyle.fill;
    canvas.drawPath(jacketPath, jacketPaint);

    // Rider Arm to handlebar
    final armPaint =
        Paint()
          ..color = const Color(0xFF374151)
          ..strokeWidth = 3.5
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;
    canvas.drawLine(const Offset(72, 26), const Offset(86, 20), armPaint);

    // 4. Wheels with rotating spokes
    _drawWheel(canvas, const Offset(30, 62), 14, wheelRotation);
    _drawWheel(canvas, const Offset(100, 62), 14, wheelRotation);
    canvas.restore();
  }

  void _drawWheel(Canvas canvas, Offset center, double radius, double angle) {
    // Tire
    final tirePaint =
        Paint()
          ..color = const Color(0xFF1F2937)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5.5;
    canvas.drawCircle(center, radius, tirePaint);

    // Rim
    final rimPaint =
        Paint()
          ..color = const Color(0xFFE5E7EB)
          ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius - 2.8, rimPaint);

    // Hub
    final hubPaint =
        Paint()
          ..color = const Color(0xFF374151)
          ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 3.2, hubPaint);

    // Rotating Spokes
    final spokePaint =
        Paint()
          ..color = const Color(0xFF9CA3AF)
          ..strokeWidth = 1.5;
    for (int i = 0; i < 4; i++) {
      double spokeAngle = angle + (i * math.pi / 2);
      canvas.drawLine(
        center,
        Offset(
          center.dx + math.cos(spokeAngle) * (radius - 3),
          center.dy + math.sin(spokeAngle) * (radius - 3),
        ),
        spokePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DeliveryScooterPainter oldDelegate) =>
      oldDelegate.wheelRotation != wheelRotation ||
      oldDelegate.isLtr != isLtr;
}

// Moving Road & Speed Lines Painter
class _RoadAndSpeedLinesPainter extends CustomPainter {
  _RoadAndSpeedLinesPainter({
    required this.progress,
    required this.themeColor,
    required this.isLtr,
  });

  final double progress;
  final Color themeColor;
  final bool isLtr;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    if (!isLtr) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }

    final double w = size.width;
    final double roadY = size.height * 0.68;

    // Ground Road Line
    final roadPaint =
        Paint()
          ..color = themeColor.withValues(alpha: 0.20)
          ..strokeWidth = 1.5;
    canvas.drawLine(Offset(10, roadY), Offset(w - 10, roadY), roadPaint);

    // Moving Dashed Speed lines on the road
    final dashPaint =
        Paint()
          ..color = themeColor.withValues(alpha: 0.45)
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round;

    double dashWidth = 22;
    double dashGap = 36;
    double totalPattern = dashWidth + dashGap;
    double offset = progress * totalPattern;

    for (double x = -offset; x < w; x += totalPattern) {
      if (x + dashWidth > 15 && x < w - 15) {
        canvas.drawLine(
          Offset(x.clamp(15.0, w - 15.0), roadY + 6),
          Offset((x + dashWidth).clamp(15.0, w - 15.0), roadY + 6),
          dashPaint,
        );
      }
    }

    // Motion wind breeze lines behind scooter
    final windPaint =
        Paint()
          ..color = themeColor.withValues(alpha: 0.25)
          ..strokeWidth = 1.5
          ..strokeCap = StrokeCap.round;

    double windOffset = (progress * 60) % 60;
    canvas.drawLine(
      Offset(45 - windOffset, roadY - 32),
      Offset(20 - windOffset, roadY - 32),
      windPaint,
    );
    canvas.drawLine(
      Offset(55 - windOffset, roadY - 20),
      Offset(35 - windOffset, roadY - 20),
      windPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _RoadAndSpeedLinesPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isLtr != isLtr;
}
