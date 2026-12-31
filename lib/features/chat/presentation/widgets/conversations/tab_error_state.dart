import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const TabErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, size: 64.sp, color: ColorsManager.error),
        SizedBox(height: 16.h),
        Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14.sp, color: ColorsManager.error),
        ),
        SizedBox(height: 16.h),
        ElevatedButton(onPressed: onRetry, child: Text(S.of(context).retry)),
      ],
    ),
  );
}
