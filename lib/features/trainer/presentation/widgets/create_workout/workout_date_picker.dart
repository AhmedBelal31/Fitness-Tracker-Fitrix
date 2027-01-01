import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

Future<DateTime?> pickWorkoutDate(BuildContext context, DateTime currentDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final isDark = Theme.of(context).brightness == Brightness.dark;

  return showDatePicker(
    context: context,
    initialDate: currentDate.isBefore(today) ? today : currentDate,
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

String formatWorkoutDateLabel(BuildContext context, DateTime selectedDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final tomorrow = today.add(const Duration(days: 1));
  final selectedDay = DateTime(
    selectedDate.year,
    selectedDate.month,
    selectedDate.day,
  );
  final s = S.of(context);
  if (selectedDay == today) return s.today;
  if (selectedDay == tomorrow) return s.tomorrow;
  return DateFormat('EEEE, MMM d, yyyy').format(selectedDate);
}
