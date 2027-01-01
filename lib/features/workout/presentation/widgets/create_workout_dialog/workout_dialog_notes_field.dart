import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkoutDialogNotesField extends StatelessWidget {
  final TextEditingController controller;

  const WorkoutDialogNotesField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark
        ? ColorsManager.darkBorder
        : ColorsManager.lightBorder;

    return TextField(
      controller: controller,
      maxLines: 3,
      maxLength: 200,
      decoration: InputDecoration(
        hintText: s.add_workout_notes,
        hintStyle: TextStyle(
          fontSize: 12,
          color: ColorsManager.getSecondaryText(context),
        ),
        filled: true,
        fillColor: Theme.of(context).scaffoldBackgroundColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(
            color: ColorsManager.getPrimaryGreen(context),
            width: 2,
          ),
        ),
        contentPadding: EdgeInsets.all(12.w),
        counterStyle: TextStyle(
          fontSize: 10,
          color: ColorsManager.getSecondaryText(context),
        ),
      ),
      style: TextStyle(
        fontSize: 14,
        color: ColorsManager.getPrimaryText(context),
      ),
    );
  }
}
