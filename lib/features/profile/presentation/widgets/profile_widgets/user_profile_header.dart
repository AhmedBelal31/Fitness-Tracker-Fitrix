import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/services/hive_service.dart';
import '../../../../../core/theming/app_colors.dart';
import 'header/profile_animated_avatar.dart';
import 'header/profile_edit_button.dart';
import 'header/profile_header_name.dart';
import 'header/profile_header_wave.dart';

class UserProfileHeader extends StatefulWidget {
  const UserProfileHeader({super.key});

  @override
  State<UserProfileHeader> createState() => _UserProfileHeaderState();
}

class _UserProfileHeaderState extends State<UserProfileHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );
    _scaleController.forward();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final profile = HiveService().getProfile();
    final firstName = profile?.firstName ?? 'F';
    final lastName = profile?.lastName ?? 'R';

    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          gradient: isDark
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    ColorsManager.darkPrimaryGreen,
                    ColorsManager.darkSecondaryGreen,
                  ],
                )
              : ColorsManager.primaryGradient,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: ColorsManager.getPrimaryGreen(
                context,
              ).withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            ProfileHeaderWave(isDark: isDark),
            SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ProfileAnimatedAvatar(
                    firstName: firstName,
                    lastName: lastName,
                    isDark: isDark,
                  ),
                  SizedBox(height: 10.h),
                  ProfileHeaderName(
                    firstName: firstName,
                    lastName: lastName,
                    isDark: isDark,
                  ),
                  SizedBox(height: 12.h),
                  ProfileEditButton(isDark: isDark),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
