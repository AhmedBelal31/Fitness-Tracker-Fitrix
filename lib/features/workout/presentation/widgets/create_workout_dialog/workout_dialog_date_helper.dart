import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

Future<DateTime?> pickCreateWorkoutDate(
  BuildContext context,
  DateTime selectedDate,
) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final isDark = Theme.of(context).brightness == Brightness.dark;

  return showDatePicker(
    context: context,
    initialDate: selectedDate.isBefore(today) ? today : selectedDate,
    firstDate: today,
    lastDate: now.add(const Duration(days: 365)),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: isDark
              ? ColorScheme.dark(
                  primary: ColorsManager.darkPrimaryGreen,
                  onPrimary: ColorsManager.darkScaffold,
                  surface: ColorsManager.darkCardBackground,
                  onSurface: Colors.white,
                )
              : ColorScheme.light(
                  primary: ColorsManager.primaryGreen,
                  onPrimary: Colors.white,
                  surface: ColorsManager.cardBackground,
                  onSurface: ColorsManager.primaryText,
                ),
        ),
        child: child!,
      );
    },
  );
}

String formatCreateWorkoutDateLabel(
  BuildContext context,
  DateTime selectedDate,
) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final tomorrow = today.add(const Duration(days: 1));
  final selectedDay = DateTime(
    selectedDate.year,
    selectedDate.month,
    selectedDate.day,
  );
  if (selectedDay == today) return S.of(context).today;
  if (selectedDay == tomorrow) return S.of(context).tomorrow;
  return DateFormat('EEEE, MMM d, yyyy').format(selectedDate);
}
