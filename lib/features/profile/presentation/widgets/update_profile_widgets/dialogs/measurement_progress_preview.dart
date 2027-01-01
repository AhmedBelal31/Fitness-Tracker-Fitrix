import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/theming/app_colors.dart';
import '../../../../../../../generated/l10n.dart';

class MeasurementProgressPreview extends StatelessWidget {
  final double current;
  final double goal;
  final bool isMuscleMass;

  const MeasurementProgressPreview({
    super.key,
    required this.current,
    required this.goal,
    this.isMuscleMass = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final difference = (goal - current).abs();
    final isGaining = goal > current;
    final unit = isMuscleMass ? 'kg' : '%';
    final infoColor = ColorsManager.info;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: infoColor.withValues(alpha: isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: infoColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
            isGaining ? Icons.trending_up : Icons.trending_down,
            color: isGaining ? ColorsManager.success : ColorsManager.warning,
            size: 32.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isGaining
                      ? (isMuscleMass ? s.gain_muscle : s.reduce_fat)
                      : (isMuscleMass ? s.lose_muscle : s.increase_fat),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.getPrimaryText(context),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${difference.toStringAsFixed(1)} $unit ${isGaining ? s.to_gain : s.to_lose}',
                  style: TextStyle(
                    fontSize: 12,
                    color: ColorsManager.getSecondaryText(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
