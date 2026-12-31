import 'dart:math' as math;
import 'package:flutter/material.dart';

class Particle {
  double x;
  double y;
  final double size;
  final double speed;
  final double angle;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.angle,
  });
}

class ParticlesPainter extends CustomPainter {
  final List<Particle> particles;
  final double animationValue;
  final Color primaryColor;

  ParticlesPainter({
    required this.particles,
    required this.animationValue,
    required this.primaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()..style = PaintingStyle.fill;

    for (final particle in particles) {
      final progress = (animationValue + particle.speed) % 1.0;
      final distance = progress * 100;
      final x = center.dx + particle.x + math.cos(particle.angle) * distance;
      final y = center.dy + particle.y + math.sin(particle.angle) * distance;
      final opacity = 1.0 - progress;
      paint.color = primaryColor.withValues(alpha: opacity * 0.6);
      canvas.drawCircle(Offset(x, y), particle.size, paint);
    }
  }

  @override
  bool shouldRepaint(ParticlesPainter oldDelegate) => true;
}
