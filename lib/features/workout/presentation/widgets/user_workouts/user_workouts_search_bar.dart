import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class UserWorkoutsSearchField extends StatelessWidget {
  final TextEditingController controller;
  final DateTime? searchDate;
  final VoidCallback onTap;

  const UserWorkoutsSearchField({
    super.key,
    required this.controller,
    required this.searchDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return TextField(
      controller: controller,
      readOnly: true,
      onTap: onTap,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: ColorsManager.getPrimaryText(context),
      ),
      decoration: InputDecoration(
        hintText: s.search_by_date,
        hintStyle: TextStyle(
          fontSize: 14,
          color: ColorsManager.getSecondaryText(context),
        ),
        border: InputBorder.none,
        prefixIcon: Icon(
          Icons.calendar_today,
          color: ColorsManager.getPrimaryGreen(context),
          size: 20.sp,
        ),
        suffixIcon: searchDate != null
            ? null
            : Icon(
                Icons.keyboard_arrow_down,
                color: ColorsManager.getSecondaryText(context),
                size: 20.sp,
              ),
      ),
    );
  }
}

class UserWorkoutsSearchBanner extends StatelessWidget {
  final DateTime searchDate;
  final int resultCount;

  const UserWorkoutsSearchBanner({
    super.key,
    required this.searchDate,
    required this.resultCount,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final onPrimary = isDark ? ColorsManager.darkScaffold : ColorsManager.white;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: primaryGreen.withValues(alpha: isDark ? 0.15 : 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: primaryGreen.withValues(alpha: isDark ? 0.4 : 0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(Icons.search, color: onPrimary, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.searching_for,
                  style: TextStyle(
                    fontSize: 12,
                    color: ColorsManager.getSecondaryText(context),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  DateFormat('EEEE, MMMM d, yyyy').format(searchDate),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: primaryGreen,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              '$resultCount ${s.found}',
              style: TextStyle(
                fontSize: 10,
                color: onPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
