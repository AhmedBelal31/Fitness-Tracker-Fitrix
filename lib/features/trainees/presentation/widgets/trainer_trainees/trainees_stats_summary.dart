import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TraineesStatsSummary extends StatelessWidget {
  final int totalCount;

  const TraineesStatsSummary({super.key, required this.totalCount});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.people,
            value: totalCount.toString(),
            label: s.active_trainees,
            color: ColorsManager.info,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _StatCard(
            icon: Icons.fitness_center,
            value: '156',
            label: s.total_workouts,
            color: ColorsManager.success,
          ),
        ),
        SizedBox(width: 12.w),
        const Expanded(
          child: _StatCard(
            icon: Icons.calendar_today,
            value: '12',
            label: 'This Week',
            color: ColorsManager.warning,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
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
          Icon(icon, color: color, size: 28.sp),
          SizedBox(height: 8.h),
          Text(value, style: TextStyles.font20PrimaryTextSemiBold),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyles.caption,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
