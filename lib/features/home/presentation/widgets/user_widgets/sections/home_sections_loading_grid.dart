import 'dart:math' as math;

import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSectionsLoadingGrid extends StatelessWidget {
  const HomeSectionsLoadingGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 500),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (_, gridValue, child) => Opacity(
        opacity: gridValue.clamp(0.0, 1.0),
        child: Transform.scale(scale: 0.95 + (0.05 * gridValue), child: child),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 0.85,
        ),
        itemCount: 6,
        itemBuilder: (context, index) {
          return TweenAnimationBuilder<double>(
            duration: Duration(milliseconds: 600 + (index * 80)),
            tween: Tween<double>(begin: 0, end: 1),
            curve: Curves.easeInOut,
            builder: (_, value, child) {
              final clamped = value.clamp(0.0, 1.0);
              return Opacity(
                opacity: 0.3 + (0.7 * clamped),
                child: Transform.scale(
                  scale: 0.85 + (0.15 * clamped),
                  child: Transform.translate(
                    offset: Offset(0, 30 * (1 - clamped)),
                    child: child,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isDark
                      ? ColorsManager.darkBorder.withValues(alpha: 0.3)
                      : ColorsManager.lightBorder.withValues(alpha: 0.5),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: primaryGreen.withValues(alpha: isDark ? 0.1 : 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 1000),
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (_, spinValue, _) => Transform.rotate(
                    angle: spinValue * 2 * math.pi,
                    child: CircularProgressIndicator(
                      color: primaryGreen,
                      strokeWidth: 2.5,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
