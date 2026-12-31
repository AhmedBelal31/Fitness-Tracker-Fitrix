import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../data/models/notification_model.dart';
import '../cubit/notifications_cubit.dart';
import '../widgets/notification_details/notification_additional_data_card.dart';
import '../widgets/notification_details/notification_details_app_bar.dart';
import '../widgets/notification_details/notification_details_header_info.dart';
import '../widgets/notification_details/notification_mark_read_button.dart';

class NotificationDetailsScreen extends StatefulWidget {
  final NotificationModel notification;

  const NotificationDetailsScreen({super.key, required this.notification});

  @override
  State<NotificationDetailsScreen> createState() =>
      _NotificationDetailsScreenState();
}

class _NotificationDetailsScreenState extends State<NotificationDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notification = widget.notification;
    final extraData = notification.data;

    return Scaffold(
      backgroundColor: ColorsManager.getScaffoldBackground(context),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          NotificationDetailsAppBar(notification: notification),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NotificationDetailsHeaderInfo(notification: notification),
                      SizedBox(height: 24.h),
                      Text(
                        notification.body,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: ColorsManager.getPrimaryText(context),
                          height: 1.6,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      if (extraData != null && extraData.isNotEmpty) ...[
                        NotificationAdditionalDataCard(data: extraData),
                        SizedBox(height: 24.h),
                      ],
                      if (!notification.isRead)
                        NotificationMarkReadButton(
                          onPressed: () {
                            context.read<NotificationsCubit>().markAsRead(
                              notification.id,
                            );
                            setState(() {});
                          },
                        ),
                      SizedBox(height: 32.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
