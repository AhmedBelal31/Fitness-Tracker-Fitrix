import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/theming/app_colors.dart';

class HomeRecordsRefreshingIndicator extends StatelessWidget {
  const HomeRecordsRefreshingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: ColorsManager.getPrimaryGreen(
          context,
        ).withValues(alpha: isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: SizedBox(
        width: 20.w,
        height: 20.h,
        child: CircularProgressIndicator(
          color: ColorsManager.getPrimaryGreen(context),
          strokeWidth: 2,
        ),
      ),
    );
  }
}
