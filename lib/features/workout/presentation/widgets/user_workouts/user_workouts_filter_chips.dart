import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class UserWorkoutsFilterChips extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onSelected;

  const UserWorkoutsFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filters = [
      (s.all, 'all'),
      (s.in_progress, 'in_progress'),
      (s.completed, 'completed'),
      (s.today, 'today'),
      (s.this_week, 'week'),
      (s.this_month, 'month'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < filters.length; i++) ...[
            if (i > 0) SizedBox(width: 8.w),
            FilterChip(
              label: Text(filters[i].$1),
              selected: selectedFilter == filters[i].$2,
              onSelected: (_) => onSelected(filters[i].$2),
              backgroundColor: Theme.of(context).cardTheme.color,
              selectedColor: isDark
                  ? ColorsManager.darkPrimaryGreen
                  : ColorsManager.primaryGreen,
              checkmarkColor: isDark
                  ? ColorsManager.darkScaffold
                  : ColorsManager.white,
              labelStyle: TextStyle(
                fontSize: 14,
                color: selectedFilter == filters[i].$2
                    ? (isDark
                          ? ColorsManager.darkScaffold
                          : ColorsManager.white)
                    : ColorsManager.getPrimaryText(context),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

void showUserWorkoutsFilterSheet({
  required BuildContext context,
  required String selectedFilter,
  required ValueChanged<String> onSelected,
}) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Theme.of(context).cardTheme.color,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) {
      final s = S.of(sheetContext);
      final items = [
        (s.all, 'all', Icons.all_inclusive),
        (s.in_progress, 'in_progress', Icons.play_circle),
        (s.completed, 'completed', Icons.check_circle),
        (s.today, 'today', Icons.today),
        (s.this_week, 'week', Icons.date_range),
        (s.this_month, 'month', Icons.calendar_month),
      ];
      final primaryGreen = ColorsManager.getPrimaryGreen(sheetContext);

      return Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              s.filter,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: ColorsManager.getPrimaryText(sheetContext),
              ),
            ),
            SizedBox(height: 20.h),
            for (final item in items)
              ListTile(
                leading: Icon(
                  item.$3,
                  color: selectedFilter == item.$2
                      ? primaryGreen
                      : ColorsManager.getSecondaryText(sheetContext),
                ),
                title: Text(
                  item.$1,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: selectedFilter == item.$2
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: selectedFilter == item.$2
                        ? primaryGreen
                        : ColorsManager.getPrimaryText(sheetContext),
                  ),
                ),
                trailing: selectedFilter == item.$2
                    ? Icon(Icons.check, color: primaryGreen)
                    : null,
                onTap: () {
                  onSelected(item.$2);
                  Navigator.pop(sheetContext);
                },
              ),
          ],
        ),
      );
    },
  );
}
