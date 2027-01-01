import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showTrainerWorkoutsFilterSheet(BuildContext context) {
  final s = S.of(context);
  showModalBottomSheet(
    context: context,
    backgroundColor: ColorsManager.cardBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) {
      return Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(s.filter, style: TextStyles.headline3),
            SizedBox(height: 20.h),
            ListTile(
              leading: const Icon(
                Icons.all_inclusive,
                color: ColorsManager.primaryGreen,
              ),
              title: Text(s.all),
              onTap: () => Navigator.pop(sheetContext),
            ),
            ListTile(
              leading: const Icon(
                Icons.check_circle,
                color: ColorsManager.success,
              ),
              title: Text(s.completed),
              onTap: () => Navigator.pop(sheetContext),
            ),
            ListTile(
              leading: const Icon(Icons.pending, color: ColorsManager.info),
              title: Text(s.in_progress),
              onTap: () => Navigator.pop(sheetContext),
            ),
          ],
        ),
      );
    },
  );
}
