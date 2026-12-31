import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerWorkoutsStatsRow extends StatelessWidget {
  const TrainerWorkoutsStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Row(
      children: [
        Expanded(
          child: _TrainerStatCard(
            icon: Icons.fitness_center,
            value: '156',
            label: s.total_workouts,
            color: ColorsManager.info,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _TrainerStatCard(
            icon: Icons.people,
            value: '4',
            label: s.active_trainees,
            color: ColorsManager.success,
          ),
        ),
      ],
    );
  }
}

class _TrainerStatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _TrainerStatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ColorsManager.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: ColorsManager.cardShadow,
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32.sp),
          SizedBox(height: 8.h),
          Text(value, style: TextStyles.font24PrimaryTextBold),
          SizedBox(height: 4.h),
          Text(label, style: TextStyles.bodySmall, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
