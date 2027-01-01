import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkoutDialogHeader extends StatelessWidget {
  const WorkoutDialogHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Column(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 600),
          curve: Curves.elasticOut,
          builder: (_, value, _) => Transform.scale(
            scale: value,
            child: Container(
              width: 80.w,
              height: 80.w,
              decoration: BoxDecoration(
                color: primaryGreen.withValues(alpha: isDark ? 0.15 : 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.fitness_center,
                size: 40.sp,
                color: primaryGreen,
              ),
            ),
          ),
        ),
        SizedBox(height: 20.h),
        Text(
          s.create_new_workout,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 12.h),
        Text(
          s.select_workout_date,
          style: TextStyle(
            fontSize: 14,
            color: ColorsManager.getSecondaryText(context),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
