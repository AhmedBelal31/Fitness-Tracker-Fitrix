import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsSection extends StatelessWidget {
  final String title;
  final String content;
  final List<String> items;

  const TermsSection({
    super.key,
    required this.title,
    required this.content,
    this.items = const [],
  });

  @override
  Widget build(BuildContext context) {
    final textColor = ColorsManager.getPrimaryText(context);
    final bodyStyle = TextStyle(fontSize: 14, height: 1.6, color: textColor);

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
              color: textColor,
            ),
          ),
          SizedBox(height: 12.h),
          Text(content, style: bodyStyle),
          if (items.isNotEmpty) ...[
            SizedBox(height: 8.h),
            ...items.map(
              (item) => Padding(
                padding: EdgeInsets.only(left: 16.w, top: 4.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: TextStyle(fontSize: 14, color: textColor),
                    ),
                    Expanded(child: Text(item, style: bodyStyle)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
