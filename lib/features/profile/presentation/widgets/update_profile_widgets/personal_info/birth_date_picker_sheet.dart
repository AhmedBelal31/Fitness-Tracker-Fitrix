import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showBirthDatePickerSheet({
  required BuildContext context,
  required DateTime? initialDate,
  required ValueChanged<DateTime> onConfirmed,
}) {
  final s = S.of(context);
  final isDark = Theme.of(context).brightness == Brightness.dark;
  DateTime tempDate = initialDate ?? DateTime(2000, 1, 1);

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) => Container(
      height: 350.h,
      decoration: BoxDecoration(
        color: Theme.of(sheetContext).cardTheme.color,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  s.birth_date,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.getPrimaryText(sheetContext),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      child: Text(
                        s.cancel,
                        style: TextStyle(
                          color: ColorsManager.getSecondaryText(sheetContext),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        onConfirmed(tempDate);
                        Navigator.pop(sheetContext);
                      },
                      child: Text(
                        s.done,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: ColorsManager.getPrimaryGreen(sheetContext),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            color: isDark
                ? ColorsManager.darkBorder
                : ColorsManager.lightBorder,
          ),
          Expanded(
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.date,
              initialDateTime: tempDate,
              minimumDate: DateTime(1920, 1, 1),
              maximumDate: DateTime.now(),
              onDateTimeChanged: (newDate) => tempDate = newDate,
            ),
          ),
        ],
      ),
    ),
  );
}
