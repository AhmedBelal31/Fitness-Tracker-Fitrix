import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/notification_model.dart';
import '../../cubit/notifications_cubit.dart';
import 'notification_list_item.dart';

class NotificationsSliverList extends StatelessWidget {
  final List<NotificationModel> notifications;
  final bool hasMore;

  const NotificationsSliverList({
    super.key,
    required this.notifications,
    required this.hasMore,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          if (index >= notifications.length) {
            return hasMore
                ? Padding(
                    padding: EdgeInsets.all(16.h),
                    child: Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation(
                          ColorsManager.getPrimaryGreen(context),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink();
          }

          final notification = notifications[index];
          return NotificationListItem(
            notification: notification,
            index: index,
            onDelete: () => context
                .read<NotificationsCubit>()
                .deleteNotification(notification.id),
            onTap: () {
              if (!notification.isRead) {
                context.read<NotificationsCubit>().markAsRead(notification.id);
              }
              Navigator.pushNamed(
                context,
                Routes.notificationDetails,
                arguments: notification,
              );
            },
          );
        }, childCount: notifications.length + 1),
      ),
    );
  }
}
