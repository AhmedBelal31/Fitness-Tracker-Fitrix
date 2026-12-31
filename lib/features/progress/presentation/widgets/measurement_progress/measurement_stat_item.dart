import 'package:fitrix/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MeasurementStatItem extends StatelessWidget {
  final String label;
  final String value;
  final String unit;

  const MeasurementStatItem({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyles.font12Bold.copyWith(
            color: Colors.black.withValues(alpha: 0.8),
            fontWeight: FontWeight.w500,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.2),
                offset: const Offset(0, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
        SizedBox(height: 4.h),
        RichText(
          text: TextSpan(
            text: value,
            style: TextStyles.font18WhiteBold.copyWith(
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  offset: const Offset(0, 1),
                  blurRadius: 3,
                ),
              ],
            ),
            children: [
              TextSpan(
                text: ' $unit',
                style: TextStyles.font10WhiteRegular.copyWith(
                  color: Colors.white.withValues(alpha: 0.85),
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      offset: const Offset(0, 1),
                      blurRadius: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
