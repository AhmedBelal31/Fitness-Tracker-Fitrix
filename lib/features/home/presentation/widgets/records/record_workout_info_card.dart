import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import '../../../data/achievements_models.dart';

class RecordWorkoutInfoCard extends StatelessWidget {
  final WorkoutSessionModel? workout;

  const RecordWorkoutInfoCard({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    final session = workout;
    if (session == null) return const SizedBox.shrink();

    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 1200),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.scale(scale: 0.9 + (0.1 * value), child: child),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.event_note_rounded,
                  color: ColorsManager.getPrimaryGreen(context),
                  size: 20.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  s.workout_session,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.getPrimaryText(context),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            _InfoRow(
              icon: Icons.event,
              label: s.date,
              value: DateFormat('MMM d, yyyy').format(session.date),
            ),
            if (session.notes != null) ...[
              SizedBox(height: 8.h),
              _InfoRow(
                icon: Icons.notes,
                label: s.notes,
                value: session.notes!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16.sp, color: ColorsManager.getSecondaryText(context)),
        SizedBox(width: 8.w),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 14,
            color: ColorsManager.getSecondaryText(context),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: ColorsManager.getPrimaryText(context),
            ),
          ),
        ),
      ],
    );
  }
}
