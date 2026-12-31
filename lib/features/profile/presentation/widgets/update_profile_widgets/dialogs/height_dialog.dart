import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/theming/app_colors.dart';
import '../../../../../../../generated/l10n.dart';
import 'measurement_dialog_parts.dart';

Future<void> showHeightMeasurementDialog({
  required BuildContext context,
  required double currentValue,
  required void Function(double) onSave,
}) {
  var tempHeight = currentValue.clamp(100.0, 250.0);

  return showDialog<void>(
    context: context,
    builder: (_) => StatefulBuilder(
      builder: (context, setState) {
        final s = S.of(context);
        final color = ColorsManager.getPrimaryGreen(context);
        return MeasurementDialogShell(
          accentColor: color,
          icon: Icons.height,
          title: s.set_your_height,
          subtitle: s.adjust_slider_to_set_height,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                children: [
                  Text(
                    tempHeight.toStringAsFixed(0),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    'cm',
                    style: TextStyle(
                      fontSize: 14,
                      color: ColorsManager.getSecondaryText(context),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            MeasurementSliderSection(
              label: s.set_your_height,
              value: tempHeight,
              min: 100.0,
              max: 250.0,
              divisions: 150,
              unit: ' cm',
              color: color,
              onChanged: (v) => setState(() => tempHeight = v),
            ),
            SizedBox(height: 24.h),
            MeasurementDialogActions(onSave: () => onSave(tempHeight)),
          ],
        );
      },
    ),
  );
}
