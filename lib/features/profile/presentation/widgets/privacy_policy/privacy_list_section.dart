import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyListSection extends StatelessWidget {
  final String title;
  final String intro;
  final List<String> items;

  const PrivacyListSection({
    super.key,
    required this.title,
    required this.intro,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final primaryText = ColorsManager.getPrimaryText(context);
    final bodyStyle = TextStyle(fontSize: 14, height: 1.6, color: primaryText);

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
          Text(intro, style: bodyStyle),
          SizedBox(height: 8.h),
          ...items.map(
            (item) => Padding(
              padding: EdgeInsets.only(left: 16.w, top: 4.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '• ',
                    style: TextStyle(fontSize: 14, color: primaryText),
                  ),
                  Expanded(child: Text(item, style: bodyStyle)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
