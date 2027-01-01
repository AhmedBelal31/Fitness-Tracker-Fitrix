import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionReorderHeader extends StatelessWidget {
  const SectionReorderHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final borderColor = isDark
        ? ColorsManager.darkBorder
        : ColorsManager.lightBorder;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: borderColor.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(height: 20.h),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: primaryGreen.withValues(alpha: isDark ? 0.2 : 0.15),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(Icons.swap_vert, color: primaryGreen, size: 24.sp),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.reorder_sections,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.getPrimaryText(context),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    s.drag_to_reorder_sections,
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
      ],
    );
  }
}
