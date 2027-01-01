import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class FitnessIconGlowRing extends StatelessWidget {
  final double size;
  final double pulseValue;

  const FitnessIconGlowRing({
    super.key,
    required this.size,
    required this.pulseValue,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: pulseValue,
      child: Container(
        width: size + 40,
        height: size + 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              ColorsManager.darkPrimaryGreen.withValues(
                alpha: 0.2 * pulseValue,
              ),
              ColorsManager.darkSecondaryGreen.withValues(
                alpha: 0.1 * pulseValue,
              ),
              Colors.transparent,
            ],
            stops: const [0.0, 0.6, 1.0],
          ),
        ),
      ),
    );
  }
}
