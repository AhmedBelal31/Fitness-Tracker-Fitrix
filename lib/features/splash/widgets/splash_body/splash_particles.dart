import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class SplashParticles extends StatelessWidget {
  final Animation<double> fadeAnimation;

  const SplashParticles({super.key, required this.fadeAnimation});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 100,
          right: 50,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorsManager.darkAccentGreen.withValues(alpha: 0.4),
                boxShadow: [
                  BoxShadow(
                    color: ColorsManager.darkAccentGreen.withValues(alpha: 0.6),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 150,
          left: 60,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorsManager.darkSecondaryGreen.withValues(alpha: 0.3),
                boxShadow: [
                  BoxShadow(
                    color: ColorsManager.darkSecondaryGreen.withValues(
                      alpha: 0.5,
                    ),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
