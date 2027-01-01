import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import '../../../data/achievements_models.dart';

class RecordsStatsSummary extends StatelessWidget {
  final AchievementsResponse achievements;

  const RecordsStatsSummary({super.key, required this.achievements});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dividerColor = isDark
        ? ColorsManager.darkScaffold.withValues(alpha: 0.3)
        : Colors.white.withValues(alpha: 0.3);

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: isDark
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  ColorsManager.darkPrimaryGreen,
                  ColorsManager.darkSecondaryGreen,
                ],
              )
            : ColorsManager.primaryGradient,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: ColorsManager.getPrimaryGreen(
              context,
            ).withValues(alpha: isDark ? 0.4 : 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _SummaryStatItem(
            icon: Icons.emoji_events_rounded,
            value: achievements.totalRecords.toString(),
            label: s.total,
            isDark: isDark,
          ),
          Container(width: 1.w, height: 60.h, color: dividerColor),
          _SummaryStatItem(
            icon: Icons.fitness_center_rounded,
            value: achievements.weightRecords.toString(),
            label: s.weight,
            isDark: isDark,
          ),
          Container(width: 1.w, height: 60.h, color: dividerColor),
          _SummaryStatItem(
            icon: Icons.repeat_rounded,
            value: achievements.repsRecords.toString(),
            label: s.reps,
            isDark: isDark,
          ),
          Container(width: 1.w, height: 60.h, color: dividerColor),
          _SummaryStatItem(
            icon: Icons.timeline_rounded,
            value: achievements.volumeRecords.toString(),
            label: s.volume,
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}

class _SummaryStatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final bool isDark;

  const _SummaryStatItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return Column(
      children: [
        Icon(icon, color: iconColor, size: 24.sp),
        SizedBox(height: 8.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: iconColor,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: iconColor.withValues(alpha: 0.9),
          ),
        ),
      ],
    );
  }
}
