import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyLastUpdatedBadge extends StatelessWidget {
  final bool isDark;

  const PrivacyLastUpdatedBadge({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: primaryGreen.withValues(alpha: isDark ? 0.15 : 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: primaryGreen.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_today, color: primaryGreen, size: 16),
          SizedBox(width: 8.w),
          Flexible(
            child: Text(
              '${s.lastUpdated}: ${s.lastUpdatedDate}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: primaryGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
