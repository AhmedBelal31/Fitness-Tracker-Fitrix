import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/theming/app_colors.dart';
import '../../../../../../../generated/l10n.dart';
import 'measurement_dialog_parts.dart';
import 'measurement_progress_preview.dart';

Future<void> showMuscleMassMeasurementDialog({
  required BuildContext context,
  required double currentValue,
  required double goalValue,
  required void Function(double current, double goal) onSave,
}) {
  var tempCurrent = currentValue.clamp(10.0, 100.0);
  var tempGoal = goalValue.clamp(10.0, 100.0);

  return showDialog<void>(
    context: context,
    builder: (_) => StatefulBuilder(
      builder: (context, setState) {
        final s = S.of(context);
        return MeasurementDialogShell(
          accentColor: ColorsManager.success,
          icon: Icons.fitness_center,
          title: s.set_muscle_mass_goals,
          subtitle: s.adjust_sliders_to_set_goals,
          children: [
            MeasurementSliderSection(
              label: s.current_muscle_mass,
              value: tempCurrent,
              min: 10.0,
              max: 100.0,
              unit: 'kg',
              color: ColorsManager.info,
              onChanged: (v) => setState(() => tempCurrent = v),
            ),
            SizedBox(height: 20.h),
            MeasurementSliderSection(
              label: s.goal_muscle_mass,
              value: tempGoal,
              min: 10.0,
              max: 100.0,
              unit: 'kg',
              color: ColorsManager.success,
              onChanged: (v) => setState(() => tempGoal = v),
            ),
            SizedBox(height: 24.h),
            MeasurementProgressPreview(
              current: tempCurrent,
              goal: tempGoal,
              isMuscleMass: true,
            ),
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
