import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';

void drawWorkoutMeshGradient(
  Canvas canvas,
  Size size,
  double progress,
  bool isDark,
) {
  final colors = isDark
      ? const [
          Color(0xFF1A4D2E),
          ColorsManager.darkPrimaryGreen,
          Color(0xFF0D2818),
          ColorsManager.darkSecondaryGreen,
          Color(0xFF163920),
        ]
      : const [
          Color(0xFF2ECC71),
          ColorsManager.primaryGreen,
          Color(0xFF1E8449),
          ColorsManager.secondaryGreen,
          Color(0xFF27AE60),
        ];

  for (var i = 0; i < 5; i++) {
    final angle = (progress + (i * 0.2)) * math.pi * 2;
    final centerX = size.width * (0.5 + math.cos(angle) * 0.3);
    final centerY = size.height * (0.5 + math.sin(angle) * 0.3);

    final gradient = RadialGradient(
      center: Alignment(
        (centerX - size.width / 2) / (size.width / 2),
        (centerY - size.height / 2) / (size.height / 2),
      ),
      radius: 0.8,
      colors: [
        colors[i % colors.length].withValues(alpha: 0.6),
        colors[(i + 1) % colors.length].withValues(alpha: 0.3),
        Colors.transparent,
      ],
    );

    final paint = Paint()..shader = gradient.createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, paint);
  }
}

void drawWorkoutOrganicBlobs(Canvas canvas, Size size, double progress) {
  for (var i = 0; i < 4; i++) {
    final path = Path();
    final centerX = size.width * (0.3 + (i * 0.15));
    final centerY = size.height * (0.3 + math.sin(progress * math.pi + i));
    final baseRadius = size.width * 0.15;

    for (double angle = 0; angle < math.pi * 2; angle += 0.1) {
      final distortion = math.sin(angle * 3 + progress * math.pi * 2) * 15;
      final radius = baseRadius + distortion;
      final x = centerX + math.cos(angle) * radius;
      final y = centerY + math.sin(angle) * radius;
      if (angle == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    final blobPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08 - (i * 0.015))
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 30)
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, blobPaint);
  }
}

void drawWorkoutGlowingOrbs(Canvas canvas, Size size, double progress) {
  for (var i = 0; i < 8; i++) {
    final angle = (progress * 2 + (i * 0.25)) * math.pi * 2;
    final orbitRadius = size.width * (0.3 + (i % 2) * 0.15);
    final x = size.width * 0.5 + math.cos(angle) * orbitRadius;
    final y = size.height * 0.5 + math.sin(angle) * orbitRadius * 0.6;

    final orbPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withValues(alpha: 0.4),
          Colors.white.withValues(alpha: 0.1),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: Offset(x, y), radius: 20))
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);
    canvas.drawCircle(Offset(x, y), 20, orbPaint);
  }
}
