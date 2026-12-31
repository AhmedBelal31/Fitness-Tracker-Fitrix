import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import 'workout_date_picker.dart';

class WorkoutDateSelectorCard extends StatelessWidget {
  final DateTime selectedDate;
  final VoidCallback onTap;

  const WorkoutDateSelectorCard({
    super.key,
    required this.selectedDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Transform.translate(
        offset: Offset(20 * (1 - value), 0),
        child: Opacity(opacity: value, child: child),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: primaryGreen.withValues(alpha: isDark ? 0.15 : 0.1),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: primaryGreen.withValues(alpha: isDark ? 0.4 : 0.3),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: primaryGreen,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Icons.calendar_today,
                  color: isDark ? ColorsManager.darkScaffold : Colors.white,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.select_workout_date,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorsManager.getSecondaryText(context),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      formatWorkoutDateLabel(context, selectedDate),
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: primaryGreen,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: primaryGreen, size: 24.sp),
            ],
          ),
        ),
      ),
    );
  }
}
