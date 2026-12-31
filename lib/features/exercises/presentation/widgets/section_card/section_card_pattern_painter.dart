import 'dart:math' as math;

import 'package:flutter/material.dart';

class SectionCardPatternPainter extends CustomPainter {
  final bool isDark;
  final Color color;
  final double animation;

  const SectionCardPatternPainter({
    required this.isDark,
    required this.color,
    required this.animation,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (double x = 0; x < size.width; x += 35) {
      for (double y = 0; y < size.height; y += 35) {
        final offsetX = math.sin((y / 15) + (animation * math.pi * 2)) * 8;
        final offsetY = math.cos((x / 15) + (animation * math.pi * 2)) * 8;
        final pulseSize =
            2.5 + (math.sin((x + y + animation * math.pi * 4) / 8) * 1.2);
        final alphaPulse =
            (isDark ? 0.08 : 0.06) +
            (math.sin((x + y + animation * math.pi * 3) / 10) * 0.03);

        final dotPaint = Paint()
          ..color = color.withValues(alpha: alphaPulse)
          ..style = PaintingStyle.fill;
        canvas.drawCircle(
          Offset(x + offsetX, y + offsetY),
          pulseSize,
          dotPaint,
        );
      }
    }

    final gradientPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.8, -0.8),
        radius: 1.5,
        colors: [
          color.withValues(alpha: isDark ? 0.08 : 0.05),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      gradientPaint,
    );
  }

  @override
  bool shouldRepaint(SectionCardPatternPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.isDark != isDark;
}
