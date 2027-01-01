import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';

class SectionAppBarBackButton extends StatelessWidget {
  final bool isDark;

  const SectionAppBarBackButton({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final foregroundColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value.clamp(0.0, 1.0),
          child: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: foregroundColor.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: foregroundColor,
                size: 18.sp,
              ),
            ),
          ),
        );
      },
    );
  }
}
