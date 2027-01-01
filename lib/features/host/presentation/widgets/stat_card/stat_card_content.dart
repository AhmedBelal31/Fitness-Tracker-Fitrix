import 'package:fitrix/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatCardContent extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final int index;

  const StatCardContent({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final delayMs = index * 150;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 800 + delayMs),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.elasticOut,
          builder: (_, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28.sp),
          ),
        ),
        SizedBox(height: 12.h),
        TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 1000 + delayMs),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.easeOut,
          builder: (_, progress, child) => Opacity(
            opacity: progress,
            child: Transform.translate(
              offset: Offset(0, 20 * (1 - progress)),
              child: child,
            ),
          ),
          child: Text(
            value,
            style: TextStyles.font20PrimaryTextSemiBold,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 4.h),
        TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 1200 + delayMs),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.easeOut,
          builder: (_, progress, child) =>
              Opacity(opacity: progress, child: child),
          child: Text(
            title,
            style: TextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(height: 2.h),
        TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 1400 + delayMs),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.easeOut,
          builder: (_, progress, child) =>
              Opacity(opacity: progress, child: child),
          child: Text(
            subtitle,
            style: TextStyles.caption,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
