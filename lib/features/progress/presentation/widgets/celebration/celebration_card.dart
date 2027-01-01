import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import 'celebration_footer.dart';
import 'celebration_progress_badge.dart';

class CelebrationCard extends StatelessWidget {
  final String message;
  final double progressPercent;
  final bool dontShowAgain;
  final VoidCallback onToggleDontShowAgain;
  final VoidCallback onDismiss;

  const CelebrationCard({
    super.key,
    required this.message,
    required this.progressPercent,
    required this.dontShowAgain,
    required this.onToggleDontShowAgain,
    required this.onDismiss,
  });

  IconData _iconForProgress() {
    if (progressPercent >= 100) return Icons.emoji_events;
    if (progressPercent >= 75) return Icons.local_fire_department;
    if (progressPercent >= 50) return Icons.star;
    if (progressPercent >= 25) return Icons.stars;
    return Icons.celebration;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fgColor = isDark ? ColorsManager.darkScaffold : Colors.white;
    final primaryGreen = isDark
        ? ColorsManager.darkPrimaryGreen
        : ColorsManager.primaryGreen;
    final secondaryGreen = isDark
        ? ColorsManager.darkSecondaryGreen
        : ColorsManager.secondaryGreen;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 32.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryGreen, secondaryGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: primaryGreen.withValues(alpha: 0.6),
            blurRadius: 40,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(32.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.1),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.elasticOut,
                    builder: (context, value, child) => Transform.scale(
                      scale: 0.5 + (value * 0.5),
                      child: Container(
                        padding: EdgeInsets.all(24.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(
                            alpha: isDark ? 0.2 : 0.25,
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withValues(
                                alpha: 0.4 * value,
                              ),
                              blurRadius: 30 * value,
                              spreadRadius: 10 * value,
                            ),
                          ],
                        ),
                        child: Icon(
                          _iconForProgress(),
                          size: 64.sp,
                          color: fgColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    message,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: fgColor,
                      height: 1.3,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  CelebrationProgressBadge(progressPercent: progressPercent),
                ],
              ),
            ),
            CelebrationFooter(
              dontShowAgain: dontShowAgain,
              onToggleDontShowAgain: onToggleDontShowAgain,
              onDismiss: onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}
