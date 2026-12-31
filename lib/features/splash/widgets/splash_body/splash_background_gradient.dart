import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

LinearGradient buildSplashBackgroundGradient({
  required bool isDark,
  required double progress,
}) {
  if (isDark) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color.lerp(
          ColorsManager.darkScaffold,
          ColorsManager.darkSurface,
          progress * 0.5,
        )!,
        Color.lerp(
          ColorsManager.darkSurface,
          const Color(0xFF0F1419),
          progress * 0.7,
        )!,
        Color.lerp(
          const Color(0xFF0A0E14),
          ColorsManager.darkScaffold,
          progress * 0.3,
        )!,
      ],
      stops: const [0.0, 0.5, 1.0],
    );
  }

  return LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color.lerp(
        ColorsManager.lightScaffoldBackground,
        const Color(0xFFF8F9FA),
        progress,
      )!,
      Color.lerp(
        const Color(0xFFF8F9FA),
        ColorsManager.lightScaffoldBackground,
        progress,
      )!,
      Color.lerp(
        ColorsManager.lightScaffoldBackground,
        ColorsManager.mintGreen.withValues(alpha: 0.05),
        progress * 0.3,
      )!,
    ],
    stops: const [0.0, 0.5, 1.0],
  );
}
