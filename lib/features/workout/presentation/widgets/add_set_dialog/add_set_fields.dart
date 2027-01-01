import 'package:fitrix/core/common_ui/widgets/custom_text_field.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddSetFields extends StatelessWidget {
  final TextEditingController repsController;
  final TextEditingController weightController;
  final TextEditingController restTimeController;
  final TextEditingController notesController;
  final bool enabled;

  const AddSetFields({
    super.key,
    required this.repsController,
    required this.weightController,
    required this.restTimeController,
    required this.notesController,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                controller: repsController,
                label: s.reps,
                hint: '12',
                isRequired: true,
                enabled: enabled,
                keyboardType: TextInputType.number,
                prefixIcon: Icons.repeat,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return s.please_enter_reps;
                  }
                  if (int.tryParse(value) == null) {
                    return s.please_enter_valid_number;
                  }
                  return null;
                },
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: CustomTextField(
                controller: weightController,
                label: s.weight_kg,
                hint: '10',
                isRequired: true,
                enabled: enabled,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                prefixIcon: Icons.fitness_center,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return s.please_enter_weight;
                  }
                  if (double.tryParse(value) == null) {
                    return s.please_enter_valid_number;
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          controller: restTimeController,
          label: s.rest_time_seconds,
          hint: '60',
          enabled: enabled,
          keyboardType: TextInputType.number,
          prefixIcon: Icons.timer,
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          controller: notesController,
          label: s.notes,
          hint: s.optional_notes,
          enabled: enabled,
          maxLines: 2,
          prefixIcon: Icons.note_outlined,
        ),
      ],
    );
  }
}
