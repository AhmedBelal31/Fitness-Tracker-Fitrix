import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

BoxDecoration buildRoleOptionDecoration({
  required BuildContext context,
  required bool isDark,
  required bool isSelected,
}) {
  return BoxDecoration(
    gradient: isSelected
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [ColorsManager.darkSurface, ColorsManager.darkSurfaceElevated]
                : [
                    Colors.white,
                    ColorsManager.primaryGreen.withValues(alpha: 0.05),
                  ],
          )
        : null,
    color: !isSelected
        ? (isDark
              ? ColorsManager.darkSurface.withValues(alpha: 0.4)
              : ColorsManager.grey50)
        : null,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(
      color: isSelected
          ? ColorsManager.getPrimaryGreen(context)
          : (isDark
                ? ColorsManager.darkBorder.withValues(alpha: 0.3)
                : ColorsManager.lightBorder),
      width: isSelected ? 2.5 : 1,
    ),
    boxShadow: isSelected
        ? [
            BoxShadow(
              color: isDark
                  ? ColorsManager.darkPrimaryGreen.withValues(alpha: 0.3)
                  : ColorsManager.primaryGreen.withValues(alpha: 0.15),
              blurRadius: isDark ? 16 : 12,
              spreadRadius: isDark ? 1 : 0,
              offset: const Offset(0, 4),
            ),
            if (isDark)
              BoxShadow(
                color: ColorsManager.darkPrimaryGreen.withValues(alpha: 0.1),
                blurRadius: 8,
              ),
          ]
        : [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
  );
}
