import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecentWorkoutExercisesWrap extends StatelessWidget {
  final List<String> exercises;

  const RecentWorkoutExercisesWrap({super.key, required this.exercises});

  @override
  Widget build(BuildContext context) {
    if (exercises.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: exercises
              .take(3)
              .map(
                (exercise) => Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorsManager.primaryGreen.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    exercise,
                    style: TextStyles.caption.copyWith(
                      color: ColorsManager.primaryGreen,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        if (exercises.length > 3)
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: Text(
              '+${exercises.length - 3} more',
              style: TextStyles.caption,
            ),
          ),
      ],
    );
  }
}
