import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'recent_workout_formatters.dart';

class RecentWorkoutHeader extends StatelessWidget {
  final String date;
  final bool isCompleted;

  const RecentWorkoutHeader({
    super.key,
    required this.date,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final statusColor = isCompleted
        ? ColorsManager.success
        : ColorsManager.info;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  isCompleted ? Icons.check_circle : Icons.pending,
                  color: statusColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatRecentWorkoutDate(date),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.font16PrimaryTextRegular,
                    ),
                    Text(
                      isCompleted ? s.completed : s.in_progress,
                      style: TextStyles.caption.copyWith(color: statusColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Icon(Icons.chevron_right, color: ColorsManager.lightText, size: 24.sp),
      ],
    );
  }
}
