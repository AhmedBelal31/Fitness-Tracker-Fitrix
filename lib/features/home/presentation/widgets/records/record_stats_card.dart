import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import '../../../data/achievements_models.dart';

class RecordStatsCard extends StatelessWidget {
  final RecordModel record;

  const RecordStatsCard({super.key, required this.record});

  String _recordTypeLabel(int recordType, S s) {
    switch (recordType) {
      case 1:
        return s.weight;
      case 2:
        return s.reps;
      case 3:
        return s.volume;
      default:
        return 'Unknown';
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 1000),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(-30 * (1 - value), 0),
            child: child,
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _RecordStatItem(
              icon: Icons.fitness_center,
              value: record.value.toStringAsFixed(
                record.recordType == 3 ? 0 : 1,
              ),
              label: _recordTypeLabel(record.recordType, s),
            ),
            Container(
              width: 1.w,
              height: 60.h,
              color: isDark
                  ? ColorsManager.darkBorder.withValues(alpha: 0.3)
                  : ColorsManager.lightBorder.withValues(alpha: 0.5),
            ),
            _RecordStatItem(
              icon: Icons.calendar_today,
              value: DateFormat('MMM d').format(record.createdAtUtc),
              label: s.date,
            ),
          ],
        ),
      ),
    );
  }
}

class _RecordStatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _RecordStatItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: ColorsManager.getPrimaryGreen(context), size: 28.sp),
        SizedBox(height: 8.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: ColorsManager.getSecondaryText(context),
          ),
        ),
      ],
    );
  }
}
