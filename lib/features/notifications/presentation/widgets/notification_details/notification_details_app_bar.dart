import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/notification_model.dart';
import '../notification_delete_dialog.dart';
import '../notification_details_painters.dart';
import '../notification_type_icon.dart';
import 'notification_app_bar_action.dart';

class NotificationDetailsAppBar extends StatefulWidget {
  final NotificationModel notification;

  const NotificationDetailsAppBar({super.key, required this.notification});

  @override
  State<NotificationDetailsAppBar> createState() =>
      _NotificationDetailsAppBarState();
}

class _NotificationDetailsAppBarState extends State<NotificationDetailsAppBar>
    with TickerProviderStateMixin {
  late final AnimationController _waveController;
  late final AnimationController _particleController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
    _particleController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final secondaryGreen = ColorsManager.getSecondaryGreen(context);

    return SliverAppBar(
      expandedHeight: 200.h,
      pinned: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: NotificationAppBarAction(
        icon: Icons.arrow_back_ios_new,
        color: Colors.black,
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        NotificationAppBarAction(
          icon: Icons.delete_outline,
          color: ColorsManager.error,
          onPressed: () => showNotificationDeleteDialog(
            context: context,
            notificationId: widget.notification.id,
          ),
        ),
        SizedBox(width: 8.w),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [secondaryGreen, secondaryGreen],
                ),
              ),
            ),
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _waveController,
                builder: (_, _) => CustomPaint(
                  painter: AnimatedWavePainter(
                    animationValue: _waveController.value,
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _particleController,
                builder: (_, _) => CustomPaint(
                  painter: FloatingParticlesPainter(
                    animationValue: _particleController.value,
                    particleColor: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
              ),
            ),
            Center(
              child: AnimatedBuilder(
                animation: _particleController,
                builder: (_, _) {
                  final scale =
                      1.0 +
                      (math.sin(_particleController.value * 2 * math.pi) * 0.1);
                  return Transform.scale(
                    scale: scale,
                    child: Hero(
                      tag: 'notification_${widget.notification.id}',
                      child: Container(
                        padding: EdgeInsets.all(20.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withValues(alpha: 0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: NotificationTypeIcon(
                          type: widget.notification.type,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
