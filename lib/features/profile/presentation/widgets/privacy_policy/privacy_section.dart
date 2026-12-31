import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacySection extends StatelessWidget {
  final String title;
  final String content;

  const PrivacySection({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    final primaryText = ColorsManager.getPrimaryText(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: primaryText,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            content,
            style: TextStyle(fontSize: 14, height: 1.6, color: primaryText),
          ),
        ],
      ),
    );
  }
}
