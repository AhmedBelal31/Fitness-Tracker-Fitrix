import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/trainer/data/models/trainee_data.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TraineeCardInfo extends StatelessWidget {
  final TraineeData trainee;

  const TraineeCardInfo({super.key, required this.trainee});

  String _formatLastWorkout(DateTime date) {
    final difference = DateTime.now().difference(date).inDays;
    if (difference == 0) return 'Today';
    if (difference == 1) return 'Yesterday';
    if (difference < 7) return '$difference days ago';
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final secondaryText = ColorsManager.getSecondaryText(context);
    final lastWorkout = trainee.lastWorkoutDate;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${trainee.firstName} ${trainee.lastName}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: ColorsManager.getPrimaryText(context),
            ),
          ),
          SizedBox(height: 4.h),
          Row(
            children: [
              Icon(Icons.fitness_center, size: 14.sp, color: secondaryText),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  '${trainee.completedWorkouts ?? 0} ${S.of(context).workouts_completed}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.sp, color: secondaryText),
                ),
              ),
            ],
          ),
          if (lastWorkout != null) ...[
            SizedBox(height: 4.h),
            Row(
              children: [
                Icon(Icons.access_time, size: 14.sp, color: secondaryText),
                SizedBox(width: 4.w),
                Text(
                  _formatLastWorkout(lastWorkout),
                  style: TextStyle(fontSize: 12.sp, color: secondaryText),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
