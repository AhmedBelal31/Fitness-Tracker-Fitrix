import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

void showSortOptionsSheet({
  required BuildContext context,
  required String currentSort,
  required ValueChanged<String> onSortChanged,
}) {
  final s = S.of(context);
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showModalBottomSheet(
    context: context,
    backgroundColor: Theme.of(context).cardTheme.color,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (_) => Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            margin: EdgeInsets.only(bottom: 16.h),
            decoration: BoxDecoration(
              color: isDark
                  ? ColorsManager.darkBorder
                  : ColorsManager.lightBorder,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          Text(
            s.sort_by,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ColorsManager.getPrimaryText(context),
            ),
          ),
          SizedBox(height: 20.h),
          _SortOptionTile(
            icon: Icons.sort_by_alpha,
            title: s.name_a_z,
            value: 'name',
            isSelected: currentSort == 'name',
            onSortChanged: onSortChanged,
          ),
          SizedBox(height: 8.h),
          _SortOptionTile(
            icon: Icons.trending_up,
            title: s.difficulty,
            value: 'difficulty',
            isSelected: currentSort == 'difficulty',
            onSortChanged: onSortChanged,
          ),
          SizedBox(height: 8.h),
        ],
      ),
    ),
  );
}

class _SortOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool isSelected;
  final ValueChanged<String> onSortChanged;

  const _SortOptionTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.isSelected,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Container(
      decoration: BoxDecoration(
        color: isSelected
            ? primaryGreen.withValues(alpha: isDark ? 0.2 : 0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isSelected
              ? primaryGreen
              : (isDark ? ColorsManager.darkBorder : ColorsManager.lightBorder),
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        leading: Icon(
          icon,
          color: isSelected
              ? primaryGreen
              : ColorsManager.getSecondaryText(context),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontFamily: GoogleFonts.openSans().fontFamily,
            fontSize: 16,
            color: isSelected
                ? primaryGreen
                : ColorsManager.getPrimaryText(context),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        trailing: isSelected
            ? Icon(Icons.check_circle, color: primaryGreen)
            : Icon(
                Icons.circle_outlined,
                color: ColorsManager.getSecondaryText(
                  context,
                ).withValues(alpha: 0.3),
              ),
        onTap: () {
          onSortChanged(value);
          Navigator.pop(context);
        },
      ),
    );
  }
}
