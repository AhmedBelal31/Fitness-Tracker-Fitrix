import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'workout_header_effects.dart';

class WorkoutHeaderPainter extends CustomPainter {
  final double progress;
  final double shrinkProgress;
  final bool isDark;
  final bool isCompleted;

  WorkoutHeaderPainter({
    required this.progress,
    required this.shrinkProgress,
    required this.isDark,
    required this.isCompleted,
  });

  @override
  void paint(Canvas canvas, Size size) {
    drawWorkoutMeshGradient(canvas, size, progress, isDark);
    drawWorkoutOrganicBlobs(canvas, size, progress);
    _drawAnimatedGrid(canvas, size);
    _drawLiquidWave(canvas, size);
    drawWorkoutGlowingOrbs(canvas, size, progress);
    _drawNoiseTexture(canvas, size);
  }

  void _drawAnimatedGrid(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const spacing = 40.0;
    final offset = (progress * spacing) % spacing;

    for (double x = -spacing + offset; x < size.width + spacing; x += spacing) {
      final wavyPath = Path();
      for (double y = 0; y <= size.height; y += 2) {
        final wave = math.sin((y / 50) + (progress * math.pi * 2)) * 5;
        if (y == 0) {
          wavyPath.moveTo(x + wave, y);
        } else {
          wavyPath.lineTo(x + wave, y);
        }
      }
      canvas.drawPath(wavyPath, gridPaint);
    }

    for (
      double y = -spacing + offset;
      y < size.height + spacing;
      y += spacing
    ) {
      final wavyPath = Path();
      for (double x = 0; x <= size.width; x += 2) {
        final wave = math.sin((x / 50) + (progress * math.pi * 2)) * 5;
        if (x == 0) {
          wavyPath.moveTo(x, y + wave);
        } else {
          wavyPath.lineTo(x, y + wave);
        }
      }
      canvas.drawPath(wavyPath, gridPaint);
    }
  }

  void _drawLiquidWave(Canvas canvas, Size size) {
    final path = Path()..moveTo(0, size.height * 0.7);
    for (double x = 0; x <= size.width; x += 2) {
      final wave1 =
          math.sin((x / size.width * math.pi * 2) + (progress * math.pi * 2)) *
          25;
      final wave2 =
          math.sin((x / size.width * math.pi * 4) + (progress * math.pi * 3)) *
          15;
      final wave3 =
          math.sin((x / size.width * math.pi * 6) + (progress * math.pi * 4)) *
          8;
      path.lineTo(x, size.height * 0.7 + wave1 + wave2 + wave3);
    }
    path
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final wavePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: 0.15),
          Colors.white.withValues(alpha: 0.05),
        ],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, wavePaint);
  }

  void _drawNoiseTexture(Canvas canvas, Size size) {
    final random = math.Random(42);
    final noisePaint = Paint()..color = Colors.white.withValues(alpha: 0.03);
    for (var i = 0; i < 200; i++) {
      canvas.drawCircle(
        Offset(
          random.nextDouble() * size.width,
          random.nextDouble() * size.height,
        ),
        1,
        noisePaint,
      );
    }
  }

  @override
  bool shouldRepaint(WorkoutHeaderPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.shrinkProgress != shrinkProgress;
}
