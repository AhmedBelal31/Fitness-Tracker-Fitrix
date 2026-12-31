import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class SplashLoadingIndicator extends StatelessWidget {
  final Animation<double> fadeAnimation;

  const SplashLoadingIndicator({super.key, required this.fadeAnimation});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FadeTransition(
      opacity: fadeAnimation,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: isDark ? 60 : 50,
            height: isDark ? 60 : 50,
            decoration: BoxDecoration(
              shape: isDark ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: isDark ? null : BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color:
                      (isDark
                              ? ColorsManager.darkPrimaryGreen
                              : ColorsManager.primaryGreen)
                          .withValues(alpha: isDark ? 0.3 : 0.2),
                  blurRadius: isDark ? 20 : 10,
                  spreadRadius: isDark ? 2 : 1,
                  offset: isDark ? Offset.zero : const Offset(0, 3),
                ),
              ],
            ),
          ),
          SizedBox(
            width: isDark ? 45 : 40,
            height: isDark ? 45 : 40,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                ColorsManager.getPrimaryGreen(context),
              ),
              strokeWidth: isDark ? 3.5 : 3,
              backgroundColor: isDark
                  ? ColorsManager.darkSurface
                  : ColorsManager.lightGreen.withValues(alpha: 0.2),
            ),
          ),
        ],
      ),
    );
  }
}
