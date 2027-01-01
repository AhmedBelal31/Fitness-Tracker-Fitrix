import 'package:flutter/material.dart';
import 'dialogs/body_fat_dialog.dart';
import 'dialogs/height_dialog.dart';
import 'dialogs/muscle_mass_dialog.dart';
import 'dialogs/weight_dialog.dart';

class MeasurementDialogHelper {
  static Future<void> showBodyFatDialog({
    required BuildContext context,
    required double currentValue,
    required double goalValue,
    required void Function(double current, double goal) onSave,
  }) => showBodyFatMeasurementDialog(
    context: context,
    currentValue: currentValue,
    goalValue: goalValue,
    onSave: onSave,
  );

  static Future<void> showHeightDialog({
    required BuildContext context,
    required double currentValue,
    required void Function(double) onSave,
  }) => showHeightMeasurementDialog(
    context: context,
    currentValue: currentValue,
    onSave: onSave,
  );

  static Future<void> showMuscleMassDialog({
    required BuildContext context,
    required double currentValue,
    required double goalValue,
    required void Function(double current, double goal) onSave,
  }) => showMuscleMassMeasurementDialog(
    context: context,
    currentValue: currentValue,
    goalValue: goalValue,
    onSave: onSave,
  );

  static Future<void> showWeightDialog({
    required BuildContext context,
    required double currentValue,
    required bool isGoal,
    required void Function(double) onSave,
  }) => showWeightMeasurementDialog(
    context: context,
    currentValue: currentValue,
    isGoal: isGoal,
    onSave: onSave,
  );
}
