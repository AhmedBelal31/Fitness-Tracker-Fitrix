import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/notification_model.dart';

class NotificationDetailsHeaderInfo extends StatelessWidget {
  final NotificationModel notification;

  const NotificationDetailsHeaderInfo({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final borderColor = ColorsManager.getBorderColor(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: primaryGreen.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: primaryGreen.withValues(alpha: 0.3)),
          ),
          child: Text(
            notification.type.displayName.toUpperCase(),
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.bold,
              color: primaryGreen,
              letterSpacing: 1,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          notification.title,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
            height: 1.3,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Icon(
              Icons.access_time,
              size: 16.sp,
              color: ColorsManager.getSecondaryText(context),
            ),
            SizedBox(width: 6.w),
            Text(
              timeago.format(notification.createdAtUtc),
              style: TextStyle(
                fontSize: 13.sp,
                color: ColorsManager.getSecondaryText(context),
              ),
            ),
            SizedBox(width: 16.w),
            if (!notification.isRead)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: primaryGreen,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  'NEW',
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 24.h),
        Container(
          height: 1,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                borderColor.withValues(alpha: 0),
                borderColor,
                borderColor.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
