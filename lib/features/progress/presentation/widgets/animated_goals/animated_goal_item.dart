import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/features/progress/data/models/goal_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'goal_progress_bar.dart';
import 'goal_stat_chip.dart';

class AnimatedGoalItem extends StatelessWidget {
  final GoalData goal;
  final Animation<double> progressAnimation;
  final Color color;

  const AnimatedGoalItem({
    super.key,
    required this.goal,
    required this.progressAnimation,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progressAnimation,
      builder: (context, child) {
        final animatedProgress =
            goal.progressPercentage * progressAnimation.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(goal.icon, style: TextStyle(fontSize: 20.sp)),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.title,
                        style: TextStyles.font14PrimaryTextMedium,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        goal.progressText,
                        style: TextStyles.caption.copyWith(
                          color: goal.isAchieved
                              ? ColorsManager.success
                              : ColorsManager.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    gradient: goal.isAchieved
                        ? ColorsManager.primaryGradient
                        : LinearGradient(
                            colors: [
                              color.withValues(alpha: 0.2),
                              color.withValues(alpha: 0.1),
                            ],
                          ),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${animatedProgress.toStringAsFixed(0)}%',
                    style: TextStyles.font14Bold.copyWith(
                      color: goal.isAchieved ? ColorsManager.whiteText : color,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            GoalProgressBar(
              animatedProgress: animatedProgress,
              isAchieved: goal.isAchieved,
              color: color,
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GoalStatChip(
                  label: 'Start',
                  value: goal.startValue,
                  unit: goal.unit,
                  color: Colors.grey,
                ),
                GoalStatChip(
                  label: 'Current',
                  value: goal.currentValue,
                  unit: goal.unit,
                  color: color,
                ),
                GoalStatChip(
                  label: 'Goal',
                  value: goal.goalValue,
                  unit: goal.unit,
                  color: ColorsManager.primaryGreen,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
