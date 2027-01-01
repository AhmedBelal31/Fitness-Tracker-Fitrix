import 'package:fitrix/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GoalStatChip extends StatelessWidget {
  final String label;
  final double value;
  final String unit;
  final Color color;

  const GoalStatChip({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyles.caption.copyWith(fontSize: 9.sp)),
          Text(
            '${value.toStringAsFixed(1)}$unit',
            style: TextStyles.font12Bold.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
