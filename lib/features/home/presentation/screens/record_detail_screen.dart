import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import '../../data/achievements_models.dart';
import '../widgets/records/record_detail_hero_card.dart';
import '../widgets/records/record_exercise_info_card.dart';
import '../widgets/records/record_stats_card.dart';
import '../widgets/records/record_workout_info_card.dart';

class RecordDetailScreen extends StatelessWidget {
  final MilestoneModel milestone;

  const RecordDetailScreen({super.key, required this.milestone});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          s.record_details,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20.sp,
            color: ColorsManager.getPrimaryText(context),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            RecordDetailHeroCard(milestone: milestone),
            SizedBox(height: 24.h),
            RecordExerciseInfoCard(milestone: milestone),
            SizedBox(height: 16.h),
            RecordStatsCard(record: milestone.record),
            SizedBox(height: 16.h),
            RecordWorkoutInfoCard(workout: milestone.record.workoutSession),
          ],
        ),
      ),
    );
  }
}
