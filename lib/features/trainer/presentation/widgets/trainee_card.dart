import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/trainee_data.dart';
import 'assign_workout_dialog.dart';
import 'trainee_card/trainee_card_avatar.dart';
import 'trainee_card/trainee_card_info.dart';
import 'trainee_card/trainee_card_menu.dart';

class TraineeCard extends StatelessWidget {
  final TraineeData trainee;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const TraineeCard({
    super.key,
    required this.trainee,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                TraineeCardAvatar(trainee: trainee),
                SizedBox(width: 16.w),
                TraineeCardInfo(trainee: trainee),
                TraineeCardMenu(
                  onView: onTap,
                  onAssignWorkout: () => showDialog(
                    context: context,
                    builder: (_) => AssignWorkoutDialog(traineeId: trainee.id),
                  ),
                  onRemove: onRemove,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
