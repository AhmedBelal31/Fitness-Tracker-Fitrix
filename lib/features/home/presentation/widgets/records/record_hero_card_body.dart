import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import '../../../data/achievements_models.dart';

class RecordHeroCardBody extends StatelessWidget {
  final MilestoneModel milestone;
  final double rotateValue;
  final double glowValue;
  final double shimmerStop;

  const RecordHeroCardBody({
    super.key,
    required this.milestone,
    required this.rotateValue,
    required this.glowValue,
    required this.shimmerStop,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: ColorsManager.warning.withValues(alpha: 0.3 * glowValue),
            blurRadius: 40,
            spreadRadius: 10,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(32.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              ColorsManager.warning,
              ColorsManager.warning.withValues(alpha: 0.8),
              ColorsManager.warning.withValues(alpha: 0.6),
            ],
          ),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Column(
          children: [
            Transform.rotate(
              angle: rotateValue * math.pi / 4,
              child: Transform.scale(
                scale: 1.0 + (glowValue * 0.1),
                child: Container(
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withValues(alpha: 0.3 * glowValue),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Text(
                    milestone.icon,
                    style: TextStyle(fontSize: 80.sp),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  Colors.white.withValues(alpha: 0.8),
                  Colors.white,
                ],
                stops: [0.0, shimmerStop, 1.0],
              ).createShader(bounds),
              child: Text(
                milestone.title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              milestone.description,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withValues(alpha: 0.9),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
