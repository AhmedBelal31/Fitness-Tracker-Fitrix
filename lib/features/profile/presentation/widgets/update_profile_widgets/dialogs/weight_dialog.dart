import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/theming/app_colors.dart';
import '../../../../../../../generated/l10n.dart';
import 'measurement_dialog_parts.dart';

Future<void> showWeightMeasurementDialog({
  required BuildContext context,
  required double currentValue,
  required bool isGoal,
  required void Function(double) onSave,
}) {
  var tempWeight = currentValue.clamp(30.0, 200.0);

  return showDialog<void>(
    context: context,
    builder: (_) => StatefulBuilder(
      builder: (context, setState) {
        final s = S.of(context);
        final color = isGoal ? ColorsManager.success : ColorsManager.info;
        return MeasurementDialogShell(
          accentColor: color,
          icon: isGoal ? Icons.flag : Icons.monitor_weight,
          title: isGoal ? s.set_goal_weight : s.set_current_weight,
          subtitle: s.adjust_slider_to_set_weight,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                children: [
                  Text(
                    tempWeight.toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    'kg',
                    style: TextStyle(
                      fontSize: 16,
                      color: ColorsManager.getSecondaryText(context),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            MeasurementSliderSection(
              label: isGoal ? s.set_goal_weight : s.set_current_weight,
              value: tempWeight,
              min: 30.0,
              max: 200.0,
              divisions: 1700,
              unit: ' kg',
              color: color,
              onChanged: (v) => setState(() => tempWeight = v),
            ),
            SizedBox(height: 24.h),
            MeasurementDialogActions(onSave: () => onSave(tempWeight)),
          ],
        );
      },
    ),
  );
}
