import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyNotificationsMessage extends StatelessWidget {
  const EmptyNotificationsMessage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final primaryText = ColorsManager.getPrimaryText(context);
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 20 * (1 - value)),
                child: child,
              ),
            );
          },
          child: ShaderMask(
            shaderCallback: (bounds) {
              return LinearGradient(
                colors: [primaryText, primaryGreen, primaryText],
                stops: const [0.0, 0.5, 1.0],
              ).createShader(bounds);
            },
            child: Text(
              s.no_notifications,
              style: TextStyle(
                fontSize: 26.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(opacity: value, child: child);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 48.w),
            child: Text(
              s.no_notifications_desc,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15.sp,
                color: ColorsManager.getSecondaryText(context),
                height: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
