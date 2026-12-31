import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';

class RecordsLoadingState extends StatelessWidget {
  const RecordsLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 50.w,
            height: 50.h,
            child: CircularProgressIndicator(
              color: ColorsManager.getPrimaryGreen(context),
              strokeWidth: 3,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            s.loading_records,
            style: TextStyle(
              fontSize: 14,
              color: ColorsManager.getSecondaryText(context),
            ),
          ),
        ],
      ),
    );
  }
}
