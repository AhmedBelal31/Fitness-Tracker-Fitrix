import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionReorderItem extends StatelessWidget {
  final String section;
  final int index;

  const SectionReorderItem({
    super.key,
    required this.section,
    required this.index,
  });

  IconData _icon() {
    switch (section) {
      case 'personal':
        return Icons.person;
      case 'measurements':
        return Icons.monitor_weight;
      default:
        return Icons.info;
    }
  }

  String _title(S s) {
    switch (section) {
      case 'personal':
        return s.personal_information;
      case 'measurements':
        return s.body_measurements_and_goals;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 100)),
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: child,
        ),
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: primaryGreen.withValues(alpha: 0.2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          leading: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: primaryGreen.withValues(alpha: isDark ? 0.2 : 0.15),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Center(
              child: Icon(_icon(), color: primaryGreen, size: 24.sp),
            ),
          ),
          title: Text(
            _title(s),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: ColorsManager.getPrimaryText(context),
            ),
          ),
          trailing: Icon(
            Icons.drag_handle,
            color: ColorsManager.getSecondaryText(context),
            size: 24.sp,
          ),
        ),
      ),
    );
  }
}
