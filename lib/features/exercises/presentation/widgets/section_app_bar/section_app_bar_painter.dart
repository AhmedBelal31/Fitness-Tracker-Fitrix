import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';

class SectionAppBarPainter extends CustomPainter {
  final bool isDark;
  final double animation;

  const SectionAppBarPainter({required this.isDark, required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final baseColor = isDark ? ColorsManager.darkScaffold : Colors.white;
    _paintWaves(canvas, size, baseColor);
    _paintGrid(canvas, size, baseColor);
    _paintDots(canvas, size, baseColor);
    _paintCurvedLines(canvas, size, baseColor);
  }

  void _paintWaves(Canvas canvas, Size size, Color baseColor) {
    final paint = Paint()
      ..color = baseColor.withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (var i = 0; i < 3; i++) {
      final path = Path();
      final waveHeight = 20.0 + (i * 10);
      final offset = animation * size.width * 2;

      for (double x = -size.width; x < size.width * 2; x += 10) {
        final y =
            size.height / 2 +
            math.sin((x + offset) / 50 + (i * 0.5)) * waveHeight;
        if (x == -size.width) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, paint);
    }
  }

  void _paintGrid(Canvas canvas, Size size, Color baseColor) {
    final paint = Paint()
      ..color = baseColor.withValues(alpha: 0.03)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 50) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 50) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _paintDots(Canvas canvas, Size size, Color baseColor) {
    final paint = Paint()
      ..color = baseColor.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    for (double x = 25; x < size.width; x += 60) {
      for (double y = 25; y < size.height; y += 60) {
        final offset = math.sin(animation * 2 * math.pi + x / 30) * 3;
        canvas.drawCircle(Offset(x, y + offset), 2.5, paint);
      }
    }
  }

  void _paintCurvedLines(Canvas canvas, Size size, Color baseColor) {
    final paint = Paint()
      ..color = baseColor.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path()..moveTo(0, size.height * 0.7);
    for (double x = 0; x < size.width; x += 50) {
      final y = size.height * 0.7 + math.sin((x + animation * 200) / 80) * 30;
      path.quadraticBezierTo(x + 25, y - 15, x + 50, y);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SectionAppBarPainter oldDelegate) {
    return animation != oldDelegate.animation || isDark != oldDelegate.isDark;
  }
}
