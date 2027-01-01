import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class WorkoutNotesField extends StatelessWidget {
  final TextEditingController controller;

  const WorkoutNotesField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark
        ? ColorsManager.darkBorder
        : ColorsManager.lightBorder;

    return TextFormField(
      controller: controller,
      maxLines: 4,
      maxLength: 200,
      decoration: InputDecoration(
        hintText: s.add_workout_notes,
        hintStyle: TextStyle(
          fontSize: 12.sp,
          color: ColorsManager.getSecondaryText(context),
        ),
        filled: true,
        fillColor: Theme.of(context).cardTheme.color,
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
        counterStyle: TextStyle(
          fontSize: 10.sp,
          color: ColorsManager.getSecondaryText(context),
        ),
      ),
    );
  }
}
