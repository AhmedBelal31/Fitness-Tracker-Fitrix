import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'empty_notifications/animated_notification_bell.dart';
import 'empty_notifications/empty_notifications_dots.dart';
import 'empty_notifications/empty_notifications_message.dart';

class EmptyNotificationsWidget extends StatelessWidget {
  const EmptyNotificationsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AnimatedNotificationBell(),
          SizedBox(height: 48.h),
          const EmptyNotificationsMessage(),
          SizedBox(height: 32.h),
          const EmptyNotificationsDots(),
        ],
      ),
    );
  }
}
