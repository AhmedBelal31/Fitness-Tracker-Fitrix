import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class UserHostBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabChange;

  const UserHostBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final labelStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: primaryGreen,
    );

    return Container(
      color: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(30.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.15),
                blurRadius: 30,
                offset: const Offset(0, 10),
                spreadRadius: -5,
              ),
              BoxShadow(
                color: primaryGreen.withValues(alpha: isDark ? 0.2 : 0.1),
                blurRadius: 20,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
            child: GNav(
              rippleColor: primaryGreen.withValues(alpha: 0.15),
              hoverColor: primaryGreen.withValues(alpha: 0.08),
              haptic: true,
              tabBorderRadius: 25.r,
              curve: Curves.easeInOutCubic,
              duration: const Duration(milliseconds: 400),
              gap: 8.w,
              color: isDark
                  ? ColorsManager.darkSecondaryText
                  : ColorsManager.lightSecondaryText,
              activeColor: primaryGreen,
              iconSize: 26.sp,
              tabBackgroundColor: primaryGreen.withValues(
                alpha: isDark ? 0.2 : 0.12,
              ),
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
              tabMargin: EdgeInsets.symmetric(horizontal: 2.w),
              selectedIndex: currentIndex,
              onTabChange: onTabChange,
              tabs: [
                GButton(
                  icon: Icons.home_filled,
                  text: s.home,
                  textStyle: labelStyle,
                ),
                GButton(
                  icon: Icons.fitness_center,
                  text: s.workouts,
                  textStyle: labelStyle,
                ),
                GButton(
                  icon: Icons.show_chart_rounded,
                  text: s.progress,
                  textStyle: labelStyle,
                ),
                GButton(
                  icon: Icons.person,
                  text: s.profile,
                  textStyle: labelStyle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
