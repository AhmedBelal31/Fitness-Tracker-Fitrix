import 'dart:math' as math;
import 'package:flutter/material.dart';

class Enhanced3DBellPainter extends CustomPainter {
  final Color primaryColor;
  final Color secondaryColor;
  final bool isDark;
  final double shimmerValue;

  Enhanced3DBellPainter({
    required this.primaryColor,
    required this.secondaryColor,
    required this.isDark,
    required this.shimmerValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    _drawShadow(canvas, center);
    _drawBellBody(canvas, center);
    _drawBellRim(canvas, center);
    _drawClapper(canvas, center);
    _drawHighlights(canvas, center);
    _drawShimmer(canvas, size);
    _drawSoundWaves(canvas, center);
  }

  void _drawShadow(Canvas canvas, Offset center) {
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.15)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + 70),
        width: 100,
        height: 20,
      ),
      shadowPaint,
    );
  }

  void _drawBellBody(Canvas canvas, Offset center) {
    final bellPath = Path()
      ..moveTo(center.dx - 8, center.dy - 45)
      ..lineTo(center.dx - 8, center.dy - 55)
      ..arcToPoint(
        Offset(center.dx + 8, center.dy - 55),
        radius: const Radius.circular(8),
      )
      ..lineTo(center.dx + 8, center.dy - 45)
      ..moveTo(center.dx, center.dy - 45)
      ..quadraticBezierTo(
        center.dx - 55,
        center.dy - 45,
        center.dx - 55,
        center.dy + 15,
      )
      ..lineTo(center.dx - 45, center.dy + 25)
      ..lineTo(center.dx + 45, center.dy + 25)
      ..lineTo(center.dx + 55, center.dy + 15)
      ..quadraticBezierTo(
        center.dx + 55,
        center.dy - 45,
        center.dx,
        center.dy - 45,
      );

    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        primaryColor,
        primaryColor.withValues(alpha: 0.8),
        secondaryColor,
      ],
      stops: const [0.0, 0.5, 1.0],
    );
    canvas.drawPath(
      bellPath,
      Paint()
        ..shader = gradient.createShader(
          Rect.fromCenter(center: center, width: 120, height: 120),
        )
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      bellPath,
      Paint()
        ..color = primaryColor.withValues(alpha: isDark ? 0.8 : 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _drawBellRim(Canvas canvas, Offset center) {
    final rimRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy + 25),
      width: 90,
      height: 10,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rimRect, const Radius.circular(5)),
      Paint()
        ..shader = LinearGradient(
          colors: [primaryColor.withValues(alpha: 0.9), secondaryColor],
        ).createShader(rimRect)
        ..style = PaintingStyle.fill,
    );
  }

  void _drawClapper(Canvas canvas, Offset center) {
    canvas.drawLine(
      Offset(center.dx, center.dy - 10),
      Offset(center.dx, center.dy + 20),
      Paint()
        ..color = secondaryColor.withValues(alpha: 0.6)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke,
    );
    final clapperCenter = Offset(center.dx, center.dy + 20);
    canvas.drawCircle(
      clapperCenter,
      8,
      Paint()
        ..shader = RadialGradient(
          colors: [
            secondaryColor.withValues(alpha: 0.9),
            secondaryColor.withValues(alpha: 0.6),
          ],
        ).createShader(Rect.fromCircle(center: clapperCenter, radius: 8)),
    );
    canvas.drawCircle(
      Offset(center.dx - 2, center.dy + 18),
      3,
      Paint()..color = Colors.white.withValues(alpha: 0.6),
    );
  }

  void _drawHighlights(Canvas canvas, Offset center) {
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: isDark ? 0.3 : 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx - 20, center.dy - 15),
        width: 30,
        height: 50,
      ),
      highlightPaint,
    );
    canvas.drawCircle(Offset(center.dx + 3, center.dy - 35), 8, highlightPaint);
  }

  void _drawShimmer(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.transparent,
            Colors.white.withValues(alpha: 0.3),
            Colors.transparent,
          ],
          stops: [shimmerValue - 0.3, shimmerValue, shimmerValue + 0.3],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
        ..blendMode = BlendMode.overlay,
    );
  }

  void _drawSoundWaves(Canvas canvas, Offset center) {
    for (int i = 0; i < 3; i++) {
      final wavePaint = Paint()
        ..color = primaryColor.withValues(alpha: 0.15 - (i * 0.04))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;
      final radius = 70.0 + (i * 20);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi * 0.8,
        math.pi * 0.6,
        false,
        wavePaint,
      );
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        math.pi * 0.2,
        math.pi * 0.6,
        false,
        wavePaint,
      );
    }
  }

  @override
  bool shouldRepaint(Enhanced3DBellPainter oldDelegate) =>
      shimmerValue != oldDelegate.shimmerValue;
}
