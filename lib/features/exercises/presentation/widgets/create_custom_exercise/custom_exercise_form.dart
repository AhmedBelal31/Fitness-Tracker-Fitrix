import 'dart:io';

import 'package:fitrix/core/common_ui/widgets/custom_text_field.dart';
import 'package:fitrix/core/common_ui/widgets/form_fields/animated_form_field.dart';
import 'package:fitrix/core/common_ui/widgets/form_fields/app_image_picker.dart';
import 'package:fitrix/core/enums/difficulty_level.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_exercise_options_section.dart';
import 'custom_exercise_submit_button.dart';

class CustomExerciseForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController descriptionController;
  final TextEditingController instructionsController;
  final TextEditingController customEquipmentController;
  final File? selectedImage;
  final String? selectedEquipment;
  final bool isCustomEquipment;
  final DifficultyLevel? selectedDifficulty;
  final bool isLoading;
  final ValueChanged<File?> onImagePicked;
  final ValueChanged<String?> onEquipmentChanged;
  final ValueChanged<DifficultyLevel?> onDifficultyChanged;
  final VoidCallback onSubmit;

  const CustomExerciseForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.descriptionController,
    required this.instructionsController,
    required this.customEquipmentController,
    required this.selectedImage,
    required this.selectedEquipment,
    required this.isCustomEquipment,
    required this.selectedDifficulty,
    required this.isLoading,
    required this.onImagePicked,
    required this.onEquipmentChanged,
    required this.onDifficultyChanged,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedFormField(
              index: 0,
              child: AppImagePicker(
                selectedImage: selectedImage,
                enabled: !isLoading,
                onImagePicked: onImagePicked,
              ),
            ),
            SizedBox(height: 24.h),
            AnimatedFormField(
              index: 1,
              child: CustomTextField(
                controller: nameController,
                label: s.exercise_name,
                hint: s.eg_chest_press,
                isRequired: true,
                enabled: !isLoading,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? s.please_enter_exercise_name
                    : null,
              ),
            ),
            SizedBox(height: 20.h),
            AnimatedFormField(
              index: 2,
              child: CustomTextField(
                controller: descriptionController,
                label: s.description,
                hint: s.brief_description_of_the_exercise,
                enabled: !isLoading,
                maxLines: 3,
              ),
            ),
            SizedBox(height: 20.h),
            AnimatedFormField(
              index: 3,
              child: CustomTextField(
                controller: instructionsController,
                label: s.instructions,
                hint: s.step_by_step_instructions,
                enabled: !isLoading,
                maxLines: 4,
              ),
            ),
            SizedBox(height: 20.h),
            CustomExerciseOptionsSection(
              customEquipmentController: customEquipmentController,
              selectedEquipment: selectedEquipment,
              isCustomEquipment: isCustomEquipment,
              selectedDifficulty: selectedDifficulty,
              isLoading: isLoading,
              onEquipmentChanged: onEquipmentChanged,
              onDifficultyChanged: onDifficultyChanged,
            ),
            SizedBox(height: 32.h),
            CustomExerciseSubmitButton(
              isLoading: isLoading,
              onPressed: onSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
