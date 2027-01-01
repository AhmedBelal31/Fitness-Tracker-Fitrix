import 'package:fitrix/core/common_ui/widgets/custom_button.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../auth/data/models/params/update_profile_params.dart';
import '../../cubits/update_profile_cubit/update_profile_cubit.dart';
import '../../cubits/update_profile_cubit/update_profile_state.dart';
import '../animated_item.dart';
import 'form/profile_section_order_storage.dart';
import 'form/profile_section_tile.dart';
import 'measurements_section.dart';
import 'personal_info_section.dart';
import 'section_reorder_bottom_sheet.dart';
import 'update_profile_form_controller.dart';
import 'update_profile_validators.dart';

class UpdateProfileForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final UpdateProfileFormController controller;
  final AnimationController animController;

  const UpdateProfileForm({
    super.key,
    required this.formKey,
    required this.controller,
    required this.animController,
  });

  @override
  State<UpdateProfileForm> createState() => _UpdateProfileFormState();
}

class _UpdateProfileFormState extends State<UpdateProfileForm> {
  final GlobalKey _heightKey = GlobalKey();
  final GlobalKey _weightKey = GlobalKey();
  final GlobalKey _bodyFatKey = GlobalKey();
  final GlobalKey _muscleMassKey = GlobalKey();
  final _validators = UpdateProfileValidators();
  List<String> _sectionOrder = ['personal', 'measurements'];
  final Map<String, bool> _expandedSections = {
    'personal': true,
    'measurements': true,
  };

  @override
  void initState() {
    super.initState();
    _restoreSectionOrder();
  }

  Future<void> _restoreSectionOrder() async {
    final saved = await loadProfileSectionOrder();
    if (saved != null && mounted) {
      setState(() => _sectionOrder = saved);
    }
  }

  void _showReorderBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SectionReorderBottomSheet(
        currentOrder: _sectionOrder,
        onReorder: (newOrder) {
          setState(() => _sectionOrder = newOrder);
          saveProfileSectionOrder(newOrder);
        },
      ),
    );
  }

  void _submitProfile() {
    if (!widget.formKey.currentState!.validate()) return;
    final data = widget.controller.getFormData();
    final params = UpdateProfileParams(
      firstName: data['firstName'] as String,
      lastName: data['lastName'] as String,
      gender: widget.controller.selectedGender == 'Female' ? 2 : 1,
      phoneNumber: data['phoneNumber'] as String?,
      birthDate: data['birthDate'] as DateTime?,
      heightCm: data['heightCm'] != null
          ? (data['heightCm'] as double).toInt()
          : null,
      weightKg: data['weightKg'] as double?,
      weightGoal: data['goalWeightKg'] as double?,
      bodyFatPercent: data['bodyFatPercentage'] as double?,
      bodyFatGoal: data['goalBodyFatPercentage'] as double?,
      muscleMassKg: data['muscleMassKg'] as double?,
      muscleMassGoal: data['goalMuscleMassKg'] as double?,
    );
    context.read<UpdateProfileCubit>().updateProfile(params);
  }

  Widget _sectionContent(String section) {
    if (section == 'personal') {
      return PersonalInfoSection(controller: widget.controller);
    }
    if (section == 'measurements') {
      return MeasurementsSection(
        controller: widget.controller,
        heightKey: _heightKey,
        weightKey: _weightKey,
        bodyFatKey: _bodyFatKey,
        muscleMassKey: _muscleMassKey,
      );
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          AnimatedItem(
            controller: widget.animController,
            index: 2,
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: OutlinedButton.icon(
                onPressed: _showReorderBottomSheet,
                icon: Icon(Icons.swap_vert, color: primaryGreen),
                label: Text(
                  s.reorder_sections,
                  style: TextStyle(color: primaryGreen),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: primaryGreen),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                ),
              ),
            ),
          ),
          ..._sectionOrder.map(
            (section) => ProfileSectionTile(
              section: section,
              isExpanded: _expandedSections[section] ?? true,
              onExpansionChanged: (expanded) =>
                  setState(() => _expandedSections[section] = expanded),
              child: _sectionContent(section),
            ),
          ),
          SizedBox(height: 24.h),
          AnimatedItem(
            controller: widget.animController,
            index: 3,
            child: BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
              builder: (context, state) => CustomButton(
                text: s.saveChanges,
                icon: Icons.save,
                isLoading: state.isLoading,
                onPressed: state.isLoading
                    ? null
                    : () {
                        setState(() {});
                        if (widget.formKey.currentState!.validate() &&
                            _validators.validateGender(
                                  widget.controller.selectedGender,
                                  context,
                                ) ==
                                null) {
                          _submitProfile();
                        }
                      },
              ),
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
