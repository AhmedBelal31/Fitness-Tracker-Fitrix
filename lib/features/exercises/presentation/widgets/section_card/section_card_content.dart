import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionCardContent extends StatelessWidget {
  final dynamic section;

  const SectionCardContent({super.key, required this.section});

  IconData _sectionIcon() {
    final name = (section.name as String?)?.toLowerCase() ?? '';
    if (name.contains('chest')) return Icons.fitness_center;
    if (name.contains('back')) return Icons.accessibility_new;
    if (name.contains('leg')) return Icons.directions_run;
    if (name.contains('arm')) return Icons.sports_martial_arts;
    if (name.contains('shoulder')) return Icons.sports_gymnastics;
    if (name.contains('core') || name.contains('abs')) return Icons.spa;
    if (name.contains('cardio')) return Icons.favorite;
    return Icons.fitness_center;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final fgColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        ColorsManager.darkPrimaryGreen,
                        ColorsManager.darkSecondaryGreen,
                      ]
                    : [
                        ColorsManager.primaryGreen,
                        ColorsManager.secondaryGreen,
                      ],
              ),
              borderRadius: BorderRadius.circular(14.r),
              boxShadow: [
                BoxShadow(
                  color: primaryGreen.withValues(alpha: isDark ? 0.4 : 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(_sectionIcon(), color: fgColor, size: 28.sp),
          ),
          SizedBox(height: 16.h),
          Text(
            section.name ?? '',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: ColorsManager.getPrimaryText(context),
              height: 1.2,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (section.description != null) ...[
            SizedBox(height: 6.h),
            Text(
              section.description ?? '',
              style: TextStyle(
                fontSize: 11.sp,
                color: ColorsManager.getSecondaryText(
                  context,
                ).withValues(alpha: 0.8),
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const Spacer(),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: primaryGreen.withValues(alpha: isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: primaryGreen.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.fitness_center,
                      color: primaryGreen,
                      size: 12.sp,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      section.allExerciseNumber.toString(),
                      style: TextStyle(
                        color: primaryGreen,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: primaryGreen.withValues(alpha: isDark ? 0.15 : 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward,
                  color: primaryGreen,
                  size: 16.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
