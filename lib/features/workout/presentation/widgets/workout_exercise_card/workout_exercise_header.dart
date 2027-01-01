import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/workout/domain/entities/workout_exercise_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkoutExerciseHeader extends StatelessWidget {
  final WorkoutExerciseEntity workoutExercise;
  final bool isWorkoutCompleted;
  final VoidCallback onAddSet;

  const WorkoutExerciseHeader({
    super.key,
    required this.workoutExercise,
    required this.isWorkoutCompleted,
    required this.onAddSet,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final isCustom = workoutExercise.isCustomExercise;
    final accentColor = isCustom ? ColorsManager.info : primaryGreen;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: isDark ? 0.15 : 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  isCustom ? Icons.person : Icons.fitness_center,
                  color: accentColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workoutExercise.displayName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ColorsManager.getPrimaryText(context),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (isCustom)
                      const Text(
                        'Custom Exercise',
                        style: TextStyle(
                          fontSize: 12,
                          color: ColorsManager.info,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isWorkoutCompleted)
          IconButton(
            onPressed: onAddSet,
            icon: Icon(Icons.add_circle, color: primaryGreen, size: 28.sp),
          ),
      ],
    );
  }
}
