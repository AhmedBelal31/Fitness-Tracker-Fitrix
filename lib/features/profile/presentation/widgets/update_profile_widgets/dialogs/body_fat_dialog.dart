import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/theming/app_colors.dart';
import '../../../../../../../generated/l10n.dart';
import 'measurement_dialog_parts.dart';
import 'measurement_progress_preview.dart';

Future<void> showBodyFatMeasurementDialog({
  required BuildContext context,
  required double currentValue,
  required double goalValue,
  required void Function(double current, double goal) onSave,
}) {
  var tempCurrent = currentValue.clamp(5.0, 50.0);
  var tempGoal = goalValue.clamp(5.0, 50.0);

  return showDialog<void>(
    context: context,
    builder: (_) => StatefulBuilder(
      builder: (context, setState) {
        final s = S.of(context);
        return MeasurementDialogShell(
          accentColor: ColorsManager.warning,
          icon: Icons.donut_small,
          title: s.set_body_fat_goals,
          subtitle: s.adjust_sliders_to_set_goals,
          children: [
            MeasurementSliderSection(
              label: s.current_body_fat,
              value: tempCurrent,
              min: 5.0,
              max: 50.0,
              unit: '%',
              color: ColorsManager.warning,
              onChanged: (v) => setState(() => tempCurrent = v),
            ),
            SizedBox(height: 20.h),
            MeasurementSliderSection(
              label: s.goal_body_fat,
              value: tempGoal,
              min: 5.0,
              max: 50.0,
              unit: '%',
              color: ColorsManager.success,
              onChanged: (v) => setState(() => tempGoal = v),
            ),
            SizedBox(height: 24.h),
            MeasurementProgressPreview(current: tempCurrent, goal: tempGoal),
            SizedBox(height: 24.h),
            MeasurementDialogActions(
              onSave: () => onSave(tempCurrent, tempGoal),
            ),
          ],
        );
      },
    ),
  );
}
