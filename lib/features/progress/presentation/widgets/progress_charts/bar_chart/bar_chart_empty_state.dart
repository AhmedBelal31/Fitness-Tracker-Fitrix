import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BarChartEmptyState extends StatelessWidget {
  const BarChartEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320.h,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bar_chart,
            size: 48.sp,
            color: ColorsManager.getSecondaryText(context),
          ),
          SizedBox(height: 12.h),
          Text(
            S.of(context).no_data_available,
            style: TextStyle(
              fontSize: 14,
              color: ColorsManager.getPrimaryText(context),
            ),
          ),
        ],
      ),
    );
  }
}
