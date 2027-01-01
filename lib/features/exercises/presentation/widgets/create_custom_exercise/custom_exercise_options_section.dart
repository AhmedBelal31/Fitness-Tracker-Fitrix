import 'package:fitrix/core/common_ui/widgets/custom_text_field.dart';
import 'package:fitrix/core/common_ui/widgets/form_fields/animated_form_field.dart';
import 'package:fitrix/core/common_ui/widgets/form_fields/app_dropdown_field.dart';
import 'package:fitrix/core/enums/difficulty_level.dart';
import 'package:fitrix/core/helpers/equipment_constants.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomExerciseOptionsSection extends StatelessWidget {
  final TextEditingController customEquipmentController;
  final String? selectedEquipment;
  final bool isCustomEquipment;
  final DifficultyLevel? selectedDifficulty;
  final bool isLoading;
  final ValueChanged<String?> onEquipmentChanged;
  final ValueChanged<DifficultyLevel?> onDifficultyChanged;

  const CustomExerciseOptionsSection({
    super.key,
    required this.customEquipmentController,
    required this.selectedEquipment,
    required this.isCustomEquipment,
    required this.selectedDifficulty,
    required this.isLoading,
    required this.onEquipmentChanged,
    required this.onDifficultyChanged,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedFormField(
          index: 4,
          child: AppDropdownField(
            label: s.equipment,
            hintText: s.select_equipment,
            value: selectedEquipment,
            items: EquipmentConstants.getLocalizedEquipment(s),
            enabled: !isLoading,
            onChanged: onEquipmentChanged,
          ),
        ),
        SizedBox(height: 20.h),
        if (isCustomEquipment) ...[
          AnimatedFormField(
            index: 5,
            child: CustomTextField(
              controller: customEquipmentController,
              label: s.custom_equipment,
              hint: s.enter_your_equipment_name,
              isRequired: true,
              enabled: !isLoading,
              validator: (v) =>
                  (isCustomEquipment && (v == null || v.trim().isEmpty))
                  ? s.please_enter_custom_equipment_name
                  : null,
            ),
          ),
          SizedBox(height: 20.h),
        ],
        AnimatedFormField(
          index: 6,
          child: AppDropdownField(
            label: s.difficulty,
            hintText: s.select_difficulty,
            value: selectedDifficulty?.displayName,
            items: DifficultyLevel.values.map((e) => e.displayName).toList(),
            enabled: !isLoading,
            onChanged: (v) =>
                onDifficultyChanged(DifficultyLevel.fromString(v)),
          ),
        ),
      ],
    );
  }
}
