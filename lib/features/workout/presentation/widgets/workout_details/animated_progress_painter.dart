import 'package:flutter/material.dart';

class AnimatedProgressPainter extends CustomPainter {
  final double progress;
  final Color color;

  AnimatedProgressPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [
          color.withValues(alpha: 0.3),
          color,
          color.withValues(alpha: 0.3),
        ],
        stops: [0.0, progress, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width * progress, size.height / 2),
      paint..strokeWidth = size.height,
    );
  }

  @override
  bool shouldRepaint(AnimatedProgressPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
