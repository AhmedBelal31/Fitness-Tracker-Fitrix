import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerStatsCard extends StatelessWidget {
  const TrainerStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ColorsManager.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: ColorsManager.cardShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(value: '4', label: s.trainees, color: ColorsManager.info),
          Container(width: 1, height: 40.h, color: ColorsManager.lightBorder),
          _StatItem(
            value: '156',
            label: s.workouts,
            color: ColorsManager.success,
          ),
          Container(width: 1, height: 40.h, color: ColorsManager.lightBorder),
          const _StatItem(
            value: '3',
            label: 'Years',
            color: ColorsManager.warning,
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatItem({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyles.font24PrimaryTextBold.copyWith(color: color),
        ),
        SizedBox(height: 4.h),
        Text(label, style: TextStyles.caption),
      ],
    );
  }
}
