import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GoalsListItem extends StatelessWidget {
  final String title;
  final double progress;
  final Color color;
  final Animation<double> animation;

  const GoalsListItem({
    super.key,
    required this.title,
    required this.progress,
    required this.color,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isNegative = progress < 0;
    final activeColor = isNegative ? Colors.red : color;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final animatedProgress = progress * animation.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: ColorsManager.getPrimaryText(context),
                  ),
                ),
                Text(
                  '${animatedProgress.toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: activeColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Container(
                    height: 8.h,
                    color: isDark
                        ? ColorsManager.darkInputBackground
                        : ColorsManager.grey200,
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: (animatedProgress.abs() / 100).clamp(0.0, 1.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Container(
                      height: 8.h,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            activeColor,
                            activeColor.withValues(alpha: 0.7),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
