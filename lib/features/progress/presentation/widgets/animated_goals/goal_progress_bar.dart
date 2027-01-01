import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GoalProgressBar extends StatelessWidget {
  final double animatedProgress;
  final bool isAchieved;
  final Color color;

  const GoalProgressBar({
    super.key,
    required this.animatedProgress,
    required this.isAchieved,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 10.h,
          decoration: BoxDecoration(
            color: ColorsManager.grey200,
            borderRadius: BorderRadius.circular(5.r),
          ),
        ),
        FractionallySizedBox(
          widthFactor: (animatedProgress / 100).clamp(0.0, 1.0),
          child: Container(
            height: 10.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isAchieved
                    ? [ColorsManager.success, ColorsManager.success]
                    : [color, color.withValues(alpha: 0.7)],
              ),
              borderRadius: BorderRadius.circular(5.r),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
        ),
        if (isAchieved)
          Positioned(
            right: 4.w,
            top: 0,
            bottom: 0,
            child: Icon(Icons.check_circle, color: Colors.white, size: 10.sp),
          ),
      ],
    );
  }
}
