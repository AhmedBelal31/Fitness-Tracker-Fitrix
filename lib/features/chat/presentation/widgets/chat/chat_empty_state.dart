import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class ChatEmptyState extends StatelessWidget {
  const ChatEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline,
            size: 64.sp,
            color: ColorsManager.getSecondaryText(context),
          ),
          SizedBox(height: 16.h),
          Text(
            s.no_messages_yet,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: ColorsManager.getPrimaryText(context),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            s.start_conversation,
            style: TextStyle(
              fontSize: 14.sp,
              color: ColorsManager.getSecondaryText(context),
            ),
          ),
        ],
      ),
    );
  }
}
