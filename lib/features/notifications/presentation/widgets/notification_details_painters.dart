import 'dart:math' as math;
import 'package:flutter/material.dart';

class AnimatedWavePainter extends CustomPainter {
  final double animationValue;
  final Color color;

  AnimatedWavePainter({required this.animationValue, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..moveTo(0, size.height * 0.7);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    for (double i = 0; i <= size.width; i += 5) {
      final normalizedX = i / size.width;
      final y =
          size.height * 0.7 +
          math.sin(
                (normalizedX * 3 * math.pi) + (animationValue * 2 * math.pi),
              ) *
              15;
      path.lineTo(i, y);
    }

    path
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(AnimatedWavePainter oldDelegate) =>
      animationValue != oldDelegate.animationValue;
}

class FloatingParticlesPainter extends CustomPainter {
  final double animationValue;
  final Color particleColor;

  FloatingParticlesPainter({
    required this.animationValue,
    required this.particleColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = particleColor
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 15; i++) {
      final progress = (animationValue + (i * 0.1)) % 1.0;
      final x = (size.width / 15) * i;
      final y = size.height * progress;
      final opacity = 1.0 - progress;
      paint.color = particleColor.withValues(alpha: opacity * 0.5);
      canvas.drawCircle(Offset(x, y), 3, paint);
    }
  }

  @override
  bool shouldRepaint(FloatingParticlesPainter oldDelegate) =>
      animationValue != oldDelegate.animationValue;
}

class NotificationHeaderPainter extends CustomPainter {
  final Color primaryColor;

  NotificationHeaderPainter({required this.primaryColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 5; i++) {
      final radius = 30.0 + (i * 20);
      final opacity = 0.1 - (i * 0.015);
      paint.color = Colors.white.withValues(alpha: opacity);
      canvas.drawCircle(
        Offset(size.width * 0.2, size.height * 0.3),
        radius,
        paint,
      );
      canvas.drawCircle(
        Offset(size.width * 0.8, size.height * 0.7),
        radius * 0.7,
        paint,
      );
    }

    final path = Path()..moveTo(0, size.height * 0.7);
    for (double i = 0; i <= size.width; i += 20) {
      path.lineTo(i, size.height * 0.7 + math.sin(i * 0.02) * 10);
    }
    path
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    paint.color = primaryColor.withValues(alpha: 0.1);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(NotificationHeaderPainter oldDelegate) => false;
}
