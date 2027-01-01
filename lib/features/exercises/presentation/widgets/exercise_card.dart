import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../data/models/exercise_model.dart';
import 'exercise_card/exercise_card_image.dart';
import 'exercise_card/exercise_card_info.dart';

class ExerciseCard extends StatelessWidget {
  final ExerciseModel exercise;
  final VoidCallback onTap;
  final Widget? trailing;

  const ExerciseCard({
    super.key,
    required this.exercise,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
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
          border: Border.all(
            color: exercise.isCustomExercise
                ? ColorsManager.getPrimaryGreen(context).withValues(alpha: 0.3)
                : ColorsManager.info.withValues(alpha: isDark ? 0.3 : 0.2),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            ExerciseCardImage(exercise: exercise, isDark: isDark),
            SizedBox(width: 12.w),
            ExerciseCardInfo(exercise: exercise, isDark: isDark),
            SizedBox(width: 8.w),
            trailing ??
                Icon(
                  Icons.chevron_right,
                  color: ColorsManager.getSecondaryText(context),
                  size: 24.sp,
                ),
          ],
        ),
      ),
    );
  }
}
