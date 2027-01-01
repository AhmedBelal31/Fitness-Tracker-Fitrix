import 'dart:math' as math;

import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class FitnessIconParticles extends StatelessWidget {
  final double size;
  final double animationValue;

  const FitnessIconParticles({
    super.key,
    required this.size,
    required this.animationValue,
  });

  @override
  Widget build(BuildContext context) {
    final alpha = 0.4 * (1 - (animationValue - 0.5).abs() * 2);
    final distance = size / 2 + 30;

    return Stack(
      alignment: Alignment.center,
      children: List.generate(4, (index) {
        final angle = (index * math.pi / 2) + (animationValue * 2 * math.pi);
        return Transform.translate(
          offset: Offset(
            math.cos(angle) * distance,
            math.sin(angle) * distance,
          ),
          child: Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorsManager.darkAccentGreen.withValues(alpha: alpha),
              boxShadow: [
                BoxShadow(
                  color: ColorsManager.darkAccentGreen.withValues(alpha: 0.6),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
