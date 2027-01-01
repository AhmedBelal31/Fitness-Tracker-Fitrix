import 'dart:math' as math;

import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class ProfileHeaderPainter extends CustomPainter {
  final double animation;
  final bool isDark;

  const ProfileHeaderPainter({required this.animation, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final color = isDark ? ColorsManager.darkScaffold : Colors.white;

    final wavePaint = Paint()
      ..color = color.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (int i = 0; i < 3; i++) {
      final path = Path();
      final offset = animation * size.width;

      for (double x = -size.width; x < size.width * 2; x += 10) {
        final y =
            size.height * 0.5 + math.sin((x + offset) / 50 + (i * 0.5)) * 20;
        if (x == -size.width) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, wavePaint);
    }

    final dotPaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;

    for (double x = 30; x < size.width; x += 60) {
      for (double y = 30; y < size.height; y += 60) {
        final offset = math.sin(animation * 2 * math.pi + x / 40) * 3;
        canvas.drawCircle(Offset(x, y + offset), 3, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant ProfileHeaderPainter oldDelegate) {
    return animation != oldDelegate.animation || isDark != oldDelegate.isDark;
  }
}
