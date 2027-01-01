import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/exercises/data/models/exercise_model.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExerciseCardInfo extends StatelessWidget {
  final ExerciseModel exercise;
  final bool isDark;

  const ExerciseCardInfo({
    super.key,
    required this.exercise,
    required this.isDark,
  });

  Color _getDifficultyColor(String difficulty, BuildContext context) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return ColorsManager.success;
      case 'intermediate':
        return ColorsManager.warning;
      case 'advanced':
        return ColorsManager.error;
      default:
        return ColorsManager.getSecondaryText(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final secondaryText = ColorsManager.getSecondaryText(context);
    final difficulty = exercise.difficultyLevel;
    final equipment = exercise.equipment;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  exercise.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: ColorsManager.getPrimaryText(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (exercise.isCustomExercise)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: primaryGreen.withValues(alpha: isDark ? 0.2 : 0.1),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    S.of(context).custom,
                    style: TextStyle(
                      color: primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 4.h),
          if (difficulty != null)
            Row(
              children: [
                Icon(
                  Icons.trending_up,
                  size: 14.sp,
                  color: _getDifficultyColor(difficulty, context),
                ),
                SizedBox(width: 4.w),
                Text(
                  difficulty,
                  style: TextStyle(
                    fontSize: 12,
                    color: _getDifficultyColor(difficulty, context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          if (equipment != null && equipment.isNotEmpty) ...[
            SizedBox(height: 4.h),
            Row(
              children: [
                Icon(Icons.fitness_center, size: 14.sp, color: secondaryText),
                SizedBox(width: 4.w),
                Expanded(
                  child: Text(
                    equipment,
                    style: TextStyle(fontSize: 12, color: secondaryText),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
