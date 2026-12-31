import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../data/models/trainee_data.dart';
import 'trainee_info_card.dart';

class TraineeOverviewTab extends StatelessWidget {
  final TraineeData trainee;

  const TraineeOverviewTab({super.key, required this.trainee});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.overview,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: ColorsManager.getPrimaryText(context),
            ),
          ),
          SizedBox(height: 16.h),
          TraineeInfoCard(
            label: s.total_workouts,
            value: '${trainee.totalWorkouts ?? 0}',
            icon: Icons.fitness_center,
          ),
          if (trainee.currentWeight != null)
            TraineeInfoCard(
              label: s.current_weight,
              value: '${trainee.currentWeight} kg',
              icon: Icons.monitor_weight,
            ),
          if (trainee.age != null)
            TraineeInfoCard(
              label: s.age,
              value: '${trainee.age}',
              icon: Icons.cake,
            ),
          TraineeInfoCard(
            label: s.personal_records,
            value: '${trainee.personalRecords ?? 0}',
            icon: Icons.emoji_events,
          ),
        ],
      ),
    );
  }
}
