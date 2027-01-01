import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class CelebrationFooter extends StatelessWidget {
  final bool dontShowAgain;
  final VoidCallback onToggleDontShowAgain;
  final VoidCallback onDismiss;

  const CelebrationFooter({
    super.key,
    required this.dontShowAgain,
    required this.onToggleDontShowAgain,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fgColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: isDark ? 0.15 : 0.1),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28.r),
          bottomRight: Radius.circular(28.r),
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              onToggleDontShowAgain();
              HapticFeedback.lightImpact();
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 24.w,
                    height: 24.h,
                    decoration: BoxDecoration(
                      color: dontShowAgain ? fgColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(color: fgColor, width: 2),
                    ),
                    child: dontShowAgain
                        ? Icon(
                            Icons.check,
                            size: 16.sp,
                            color: isDark
                                ? Colors.white
                                : ColorsManager.primaryGreen,
                          )
                        : null,
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    s.dont_show_again,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: fgColor.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              onDismiss();
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              decoration: BoxDecoration(
                color: fgColor,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                s.continue_text,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : ColorsManager.primaryGreen,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
