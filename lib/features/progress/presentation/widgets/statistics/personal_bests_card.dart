import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../data/models/statistics_model.dart';

class PersonalBestsCard extends StatelessWidget {
  final StatisticsResponse stats;
  final S s;

  const PersonalBestsCard({super.key, required this.stats, required this.s});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final warningColor = isDark
        ? const Color(0xFFFFB74D)
        : ColorsManager.warning;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  const Color(0xFFE65100).withValues(alpha: 0.2),
                  const Color(0xFFF57C00).withValues(alpha: 0.1),
                ]
              : [
                  ColorsManager.warning.withValues(alpha: 0.1),
                  ColorsManager.warning.withValues(alpha: 0.05),
                ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: warningColor.withValues(alpha: isDark ? 0.5 : 0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.emoji_events, color: warningColor, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                s.personal_bests,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: ColorsManager.getPrimaryText(context),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _PersonalBestItem(
                label: s.weight,
                value: '${stats.personalBestWeight.toStringAsFixed(0)}${s.kg}',
              ),
              _PersonalBestItem(
                label: s.reps,
                value: '${stats.personalBestReps}',
              ),
              _PersonalBestItem(
                label: s.volume,
                value:
                    '${(stats.personalBestVolume / 1000).toStringAsFixed(1)}t',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PersonalBestItem extends StatelessWidget {
  final String label;
  final String value;

  const _PersonalBestItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final successColor = isDark
        ? const Color(0xFF4CAF50)
        : ColorsManager.success;

    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: successColor,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: ColorsManager.getSecondaryText(context),
          ),
        ),
      ],
    );
  }
}
