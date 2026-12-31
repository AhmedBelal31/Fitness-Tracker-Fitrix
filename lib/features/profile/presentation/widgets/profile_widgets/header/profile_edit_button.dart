import 'package:fitrix/core/routing/routes.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileEditButton extends StatelessWidget {
  final bool isDark;

  const ProfileEditButton({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 1200),
      builder: (context, value, child) {
        return Transform.scale(scale: value, child: child);
      },
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.pushNamed(context, Routes.updateProfileScreen);
        },
        icon: Icon(Icons.edit, color: primaryGreen, size: 14.sp),
        label: Text(
          s.edit_profile_and_measurements,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: primaryGreen,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? ColorsManager.darkScaffold : Colors.white,
          foregroundColor: primaryGreen,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          elevation: 4,
        ),
      ),
    );
  }
}
