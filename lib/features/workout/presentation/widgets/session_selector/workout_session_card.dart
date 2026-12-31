import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../data/workout_session_model.dart';

class WorkoutSessionCard extends StatelessWidget {
  final WorkoutSessionModel session;
  final VoidCallback onSelected;

  const WorkoutSessionCard({
    super.key,
    required this.session,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dateFormat = DateFormat('EEEE, MMM d, yyyy');
    final timeFormat = DateFormat('h:mm a');
    final isCompleted = session.isCompleted;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final secondaryText = ColorsManager.getSecondaryText(context);

    return InkWell(
      onTap: isCompleted ? null : onSelected,
      borderRadius: BorderRadius.circular(12.r),
      child: Opacity(
        opacity: isCompleted ? 0.6 : 1.0,
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isCompleted
                  ? (isDark
                        ? ColorsManager.darkBorder
                        : ColorsManager.lightBorder)
                  : primaryGreen,
              width: isCompleted ? 1 : 2,
            ),
            boxShadow: isCompleted
                ? []
                : [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.3 : 0.08,
                      ),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Row(
            children: [
              Container(
                width: 50.w,
                height: 50.w,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? (isDark
                            ? ColorsManager.darkBorder.withValues(alpha: 0.3)
                            : ColorsManager.lightBorder.withValues(alpha: 0.5))
                      : primaryGreen.withValues(alpha: isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  isCompleted ? Icons.check_circle : Icons.fitness_center,
                  color: isCompleted ? secondaryText : primaryGreen,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateFormat.format(session.date),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isCompleted
                            ? secondaryText
                            : ColorsManager.getPrimaryText(context),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        if (session.startTime != null) ...[
                          Icon(
                            Icons.schedule,
                            size: 14.sp,
                            color: secondaryText,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            timeFormat.format(session.startTime!),
                            style: TextStyle(
                              fontSize: 12,
                              color: secondaryText,
                            ),
                          ),
                          SizedBox(width: 8.w),
                        ],
                        Text(
                          '${session.workoutExercises.length} ${s.exercises}',
                          style: TextStyle(fontSize: 12, color: secondaryText),
                        ),
                        if (isCompleted) ...[
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? ColorsManager.darkBorder.withValues(
                                      alpha: 0.5,
                                    )
                                  : ColorsManager.lightBorder,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Text(
                              s.completed,
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: secondaryText,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                isCompleted ? Icons.lock : Icons.chevron_right,
                color: secondaryText,
                size: 24.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
