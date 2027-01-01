import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/workout_session_model.dart';
import 'user_workouts_filter_helper.dart';

class UserWorkoutCard extends StatelessWidget {
  final WorkoutSessionModel workout;
  final VoidCallback onTap;

  const UserWorkoutCard({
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
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final secondaryText = ColorsManager.getSecondaryText(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(
                              alpha: isDark ? 0.15 : 0.1,
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Icon(
                            workout.isCompleted
                                ? Icons.check_circle
                                : workout.startTime != null
                                ? Icons.play_circle
                                : Icons.pending,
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
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: ColorsManager.getPrimaryText(context),
                                ),
                              ),
                              Text(
                                workout.startTime != null
                                    ? DateFormat(
                                        'h:mm a',
                                      ).format(workout.startTime!)
                                    : s.not_started,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: secondaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: secondaryText, size: 24.sp),
                ],
              ),
              if (workout.notes != null && workout.notes!.isNotEmpty) ...[
                SizedBox(height: 12.h),
                Text(
                  workout.notes!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: ColorsManager.getPrimaryText(context),
                  ),
                ),
              ],
              SizedBox(height: 12.h),
              if (workout.workoutExercises.isNotEmpty)
                Wrap(
                  spacing: 16.w,
                  runSpacing: 6.h,
                  children: [
                    _MetaItem(
                      icon: Icons.fitness_center,
                      label:
                          '${workout.workoutExercises.length} ${s.exercises}',
                      color: primaryGreen,
                      textColor: secondaryText,
                    ),
                    _MetaItem(
                      icon: Icons.repeat,
                      label: '${countWorkoutSets(workout)} ${s.sets}',
                      color: primaryGreen,
                      textColor: secondaryText,
                    ),
                    if (workout.durationMinutes != null)
                      _MetaItem(
                        icon: Icons.timer,
                        label: '${workout.durationMinutes} ${s.minutes}',
                        color: primaryGreen,
                        textColor: secondaryText,
                      ),
                  ],
                )
              else
                Text(
                  s.no_exercises_added_yet,
                  style: TextStyle(
                    fontSize: 12,
                    color: secondaryText,
                    fontStyle: FontStyle.italic,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color textColor;

  const _MetaItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 16.sp, color: color),
      SizedBox(width: 4.w),
      Text(label, style: TextStyle(fontSize: 12, color: textColor)),
    ],
  );
}
