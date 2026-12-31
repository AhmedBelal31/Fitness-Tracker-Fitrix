import 'dart:math' as math;

import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class CustomExerciseHeaderPainter extends CustomPainter {
  final double animation;
  final bool isDark;

  const CustomExerciseHeaderPainter({
    required this.animation,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final color = isDark ? ColorsManager.darkScaffold : Colors.white;
    final wavePaint = Paint()
      ..color = color.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (var i = 0; i < 2; i++) {
      final path = Path();
      final offset = animation * size.width;
      for (double x = -size.width; x < size.width * 2; x += 10) {
        final y =
            size.height * 0.5 + math.sin((x + offset) / 40 + (i * 0.5)) * 15;
        if (x == -size.width) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, wavePaint);
    }

    final dotPaint = Paint()
      ..color = color.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;
    for (double x = 20; x < size.width; x += 50) {
      for (double y = 20; y < size.height; y += 50) {
        canvas.drawCircle(Offset(x, y), 2, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomExerciseHeaderPainter oldDelegate) =>
      animation != oldDelegate.animation || isDark != oldDelegate.isDark;
}
