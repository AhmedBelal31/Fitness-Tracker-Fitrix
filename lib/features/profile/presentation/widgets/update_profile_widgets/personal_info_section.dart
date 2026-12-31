import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/common_ui/widgets/custom_text_field.dart';
import '../../../../../../generated/l10n.dart';
import '../../../../auth/presentation/widgets/complete_profile_widgets/gender_selector.dart'
    show GenderSelector;
import 'personal_info/birth_date_picker_field.dart';
import 'personal_info/birth_date_picker_sheet.dart';
import 'update_profile_form_controller.dart';
import 'update_profile_validators.dart';

class PersonalInfoSection extends StatefulWidget {
  final UpdateProfileFormController controller;

  const PersonalInfoSection({super.key, required this.controller});

  @override
  State<PersonalInfoSection> createState() => _PersonalInfoSectionState();
}

class _PersonalInfoSectionState extends State<PersonalInfoSection> {
  final _validators = UpdateProfileValidators();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final genderError = _validators.validateGender(
      widget.controller.selectedGender,
      context,
    );

    return Column(
      children: [
        CustomTextField(
          controller: widget.controller.firstNameController,
          label: s.firstName,
          hint: s.enterFirstName,
          prefixIcon: Icons.person,
          validator: (v) =>
              _validators.validateRequired(v, s.firstName, context),
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          controller: widget.controller.lastNameController,
          label: s.lastName,
          hint: s.enterLastName,
          prefixIcon: Icons.person_outline,
          validator: (v) =>
              _validators.validateRequired(v, s.lastName, context),
        ),
        SizedBox(height: 16.h),
        BirthDatePickerField(
          selectedDate: widget.controller.selectedBirthDate,
          onTap: () => showBirthDatePickerSheet(
            context: context,
            initialDate: widget.controller.selectedBirthDate,
            onConfirmed: (date) {
              setState(() => widget.controller.setBirthDate(date));
            },
          ),
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          controller: widget.controller.phoneController,
          label: s.phoneNumber,
          hint: s.enterPhoneNumber,
          prefixIcon: Icons.phone_outlined,
          keyboardType: TextInputType.phone,
          validator: (v) => _validators.validatePhone(v, context),
        ),
        SizedBox(height: 16.h),
        GenderSelector(
          selected: widget.controller.selectedGender,
          onChanged: (gender) {
            setState(() => widget.controller.setGender(gender));
          },
        ),
        if (genderError != null)
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                genderError,
                style: const TextStyle(color: Colors.red, fontSize: 13),
              ),
            ),
          ),
        SizedBox(height: 24.h),
      ],
    );
  }
}
