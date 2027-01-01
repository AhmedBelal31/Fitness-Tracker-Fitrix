import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showTraineesSearchSheet(
  BuildContext context,
  ValueChanged<String> onQueryChanged,
) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: ColorsManager.cardBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.all(20.w),
      child: TextField(
        autofocus: true,
        decoration: InputDecoration(
          hintText: 'Search trainees...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        ),
        onChanged: (value) {
          onQueryChanged(value);
          Navigator.pop(sheetContext);
        },
      ),
    ),
  );
}

void showTraineesFilterSheet(BuildContext context) {
  final s = S.of(context);
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: ColorsManager.cardBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) => Padding(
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
            title: const Text('Active'),
            onTap: () => Navigator.pop(sheetContext),
          ),
          ListTile(
            leading: const Icon(
              Icons.pause_circle,
              color: ColorsManager.lightText,
            ),
            title: const Text('Inactive'),
            onTap: () => Navigator.pop(sheetContext),
          ),
        ],
      ),
    ),
  );
}

void showTraineeQuickDetailsSheet(BuildContext context, dynamic trainee) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: ColorsManager.cardBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) {
      final s = S.of(sheetContext);
      final name = (trainee.fullName as String?) ?? '';
      final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

      return Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40.r,
              backgroundColor: ColorsManager.primaryGreen,
              child: Text(
                initial,
                style: TextStyles.headline1.copyWith(
                  color: ColorsManager.whiteText,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(name, style: TextStyles.headline2),
            SizedBox(height: 8.h),
            Text(trainee.email ?? 'No email', style: TextStyles.bodyMedium),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(sheetContext),
                  icon: const Icon(Icons.fitness_center),
                  label: Text(s.workouts),
                ),
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(sheetContext),
                  icon: const Icon(Icons.trending_up),
                  label: Text(s.progress),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
