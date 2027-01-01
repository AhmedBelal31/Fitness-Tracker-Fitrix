import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'recent_workout_formatters.dart';

class RecentWorkoutStatsRow extends StatelessWidget {
  final int exerciseCount;
  final int totalSets;
  final int durationMinutes;

  const RecentWorkoutStatsRow({
    super.key,
    required this.exerciseCount,
    required this.totalSets,
    required this.durationMinutes,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Row(
      children: [
        _StatItem(
          icon: Icons.fitness_center,
          label: s.exercises,
          value: exerciseCount.toString(),
        ),
        SizedBox(width: 16.w),
        _StatItem(icon: Icons.list, label: s.sets, value: totalSets.toString()),
        SizedBox(width: 16.w),
        _StatItem(
          icon: Icons.timer,
          label: s.duration,
          value: formatRecentWorkoutDuration(durationMinutes),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 16.sp, color: ColorsManager.primaryGreen),
          SizedBox(width: 4.w),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.font14PrimaryTextMedium,
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.caption,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
