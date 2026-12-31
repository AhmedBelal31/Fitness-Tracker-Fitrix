import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'change_password_chrome.dart';

class ChangePasswordAppBar extends StatefulWidget {
  const ChangePasswordAppBar({super.key});

  @override
  State<ChangePasswordAppBar> createState() => _ChangePasswordAppBarState();
}

class _ChangePasswordAppBarState extends State<ChangePasswordAppBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _headerController;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fgColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return SliverAppBar(
      expandedHeight: 180.h,
      pinned: true,
      backgroundColor: ColorsManager.getPrimaryGreen(context),
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios, color: fgColor),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          s.changeYourPassword,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: fgColor,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [
                          ColorsManager.darkPrimaryGreen,
                          ColorsManager.darkSecondaryGreen,
                        ]
                      : [
                          ColorsManager.primaryGreen,
                          ColorsManager.secondaryGreen,
                        ],
                ),
              ),
            ),
            AnimatedBuilder(
              animation: _headerController,
              builder: (_, _) => CustomPaint(
                painter: ChangePasswordHeaderPainter(
                  animation: _headerController.value,
                  isDark: isDark,
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40.h),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 800),
                    builder: (_, value, _) => Transform.scale(
                      scale: value,
                      child: Icon(
                        Icons.security,
                        size: 64.sp,
                        color: fgColor.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    s.secure_your_account,
                    style: TextStyle(
                      fontSize: 14,
                      color: fgColor.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
