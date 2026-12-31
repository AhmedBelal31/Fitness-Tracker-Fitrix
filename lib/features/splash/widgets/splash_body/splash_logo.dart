import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class SplashLogo extends StatelessWidget {
  final Animation<double> fadeAnimation;
  final Animation<double> scaleAnimation;

  const SplashLogo({
    super.key,
    required this.fadeAnimation,
    required this.scaleAnimation,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FadeTransition(
      opacity: fadeAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (isDark)
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ColorsManager.darkPrimaryGreen.withValues(alpha: 0.3),
                      ColorsManager.darkSecondaryGreen.withValues(alpha: 0.1),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.6, 1.0],
                  ),
                ),
              ),
            Container(
              width: isDark ? 130 : 120,
              height: isDark ? 130 : 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(isDark ? 28 : 20),
                gradient: ColorsManager.getLogoGradient(context),
                boxShadow: ColorsManager.getLogoShadow(context),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(isDark ? 28 : 20),
                  border: isDark
                      ? Border.all(
                          color: ColorsManager.darkAccentGreen.withValues(
                            alpha: 0.3,
                          ),
                          width: 2,
                        )
                      : null,
                ),
                child: Icon(
                  Icons.fitness_center,
                  size: isDark ? 70 : 60,
                  color: isDark
                      ? const Color(0xFF0A0E14)
                      : ColorsManager.lightScaffoldBackground,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
