import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutDescriptionCard extends StatelessWidget {
  const AboutDescriptionCard({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: primaryGreen.withValues(alpha: isDark ? 0.1 : 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: primaryGreen.withValues(alpha: 0.2)),
      ),
      child: Text(
        s.appDescription,
        style: TextStyle(
          fontSize: 14,
          height: 1.6,
          color: ColorsManager.getPrimaryText(context),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
