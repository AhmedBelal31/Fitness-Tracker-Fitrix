import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

class SplashAppTitle extends StatelessWidget {
  final Animation<Offset> slideAnimation;
  final Animation<double> fadeAnimation;

  const SplashAppTitle({
    super.key,
    required this.slideAnimation,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SlideTransition(
      position: slideAnimation,
      child: FadeTransition(
        opacity: fadeAnimation,
        child: Column(
          children: [
            if (isDark)
              ShaderMask(
                shaderCallback: (bounds) =>
                    ColorsManager.getLogoGradient(context).createShader(bounds),
                child: Text(
                  s.appName,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 4.0,
                    height: 1.2,
                  ),
                ),
              )
            else
              Text(
                s.appName,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.getPrimaryText(context),
                  letterSpacing: 2.0,
                ),
              ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: isDark
                    ? ColorsManager.darkSurface.withValues(alpha: 0.5)
                    : Colors.transparent,
                border: isDark
                    ? Border.all(
                        color: ColorsManager.darkPrimaryGreen.withValues(
                          alpha: 0.2,
                        ),
                        width: 1,
                      )
                    : null,
              ),
              child: Text(
                s.appTagline,
                style: TextStyle(
                  fontSize: isDark ? 12 : 14,
                  color: isDark
                      ? ColorsManager.darkAccentGreen
                      : ColorsManager.primaryGreen,
                  letterSpacing: isDark ? 1.5 : 1.0,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
