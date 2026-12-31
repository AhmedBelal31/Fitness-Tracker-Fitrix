import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectSectionError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const SelectSectionError({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foregroundColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64.sp, color: ColorsManager.error),
            SizedBox(height: 24.h),
            Text(
              message,
              style: TextStyle(
                fontSize: 14,
                color: ColorsManager.getPrimaryText(context),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: () {
                HapticFeedback.mediumImpact();
                onRetry();
              },
              icon: Icon(Icons.refresh, color: foregroundColor),
              label: Text(
                S.of(context).retry,
                style: TextStyle(color: foregroundColor),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsManager.getPrimaryGreen(context),
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
