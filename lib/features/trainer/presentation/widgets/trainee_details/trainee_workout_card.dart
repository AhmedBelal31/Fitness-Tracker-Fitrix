import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../workout/data/workout_session_model.dart';

class TraineeWorkoutCard extends StatelessWidget {
  final WorkoutSessionModel workout;
  final VoidCallback onTap;

  const TraineeWorkoutCard({
    super.key,
    required this.workout,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final statusColor = workout.isCompleted
        ? ColorsManager.success
        : ColorsManager.info;
    final secondaryText = ColorsManager.getSecondaryText(context);
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: statusColor.withValues(alpha: isDark ? 0.4 : 0.3),
            width: 1.5,
          ),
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
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: isDark ? 0.15 : 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    workout.isCompleted
                        ? Icons.check_circle
                        : Icons.play_circle,
                    color: statusColor,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('EEEE, MMM d').format(workout.date),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: ColorsManager.getPrimaryText(context),
                        ),
                      ),
                      if (workout.startTime != null)
                        Text(
                          DateFormat('h:mm a').format(workout.startTime!),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: secondaryText,
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: secondaryText),
              ],
            ),
            if (workout.notes != null && workout.notes!.isNotEmpty) ...[
              SizedBox(height: 12.h),
              Text(
                workout.notes!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: secondaryText,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            if (workout.workoutExercises.isNotEmpty) ...[
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(Icons.fitness_center, size: 16.sp, color: primaryGreen),
                  SizedBox(width: 4.w),
                  Text(
                    '${workout.workoutExercises.length} ${s.exercises}',
                    style: TextStyle(fontSize: 12.sp, color: secondaryText),
                  ),
                  if (workout.durationMinutes != null) ...[
                    SizedBox(width: 16.w),
                    Icon(Icons.timer, size: 16.sp, color: primaryGreen),
                    SizedBox(width: 4.w),
                    Text(
                      '${workout.durationMinutes} ${s.minutes}',
                      style: TextStyle(fontSize: 12.sp, color: secondaryText),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
