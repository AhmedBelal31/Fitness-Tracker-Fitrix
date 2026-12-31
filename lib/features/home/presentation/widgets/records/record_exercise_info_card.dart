import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import '../../../data/achievements_models.dart';

class RecordExerciseInfoCard extends StatelessWidget {
  final MilestoneModel milestone;

  const RecordExerciseInfoCard({super.key, required this.milestone});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final exercise = milestone.record.userExercise;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(30 * (1 - value), 0),
            child: child,
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.fitness_center_rounded,
                  color: ColorsManager.getPrimaryGreen(context),
                  size: 20.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  s.exercise,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.getPrimaryText(context),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              exercise?.name ?? s.unknown_exercise,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
            if (exercise?.description != null) ...[
              SizedBox(height: 8.h),
              Text(
                exercise!.description!,
                style: TextStyle(
                  fontSize: 14,
                  color: ColorsManager.getSecondaryText(context),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
