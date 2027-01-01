import 'package:flutter/material.dart';
import 'package:fitrix/features/auth/data/models/login_profile_model.dart';

class UpdateProfileFormController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController bodyFatController = TextEditingController();
  final TextEditingController muscleMassController = TextEditingController();

  final TextEditingController weightGoalController = TextEditingController();
  final TextEditingController bodyFatGoalController = TextEditingController();
  final TextEditingController muscleMassGoalController =
      TextEditingController();

  String selectedGender = '';
  bool isInitialized = false;
  DateTime? selectedBirthDate;

  void initializeWithProfile(LoginProfileModel profile) {
    firstNameController.text = profile.firstName ?? '';
    lastNameController.text = profile.lastName ?? '';
    phoneController.text = profile.phoneNumber ?? '';
    selectedGender = (profile.gender == 1) ? 'Male' : 'Female';

    weightController.text = profile.lastWeightKg?.toString() ?? '';
    heightController.text = profile.heightCm?.toString() ?? '';
    bodyFatController.text = profile.lastBodyFatPercent?.toString() ?? '';
    muscleMassController.text = profile.lastMuscleMassKg?.toString() ?? '';

    weightGoalController.text = profile.weightGoal?.toString() ?? '';
    bodyFatGoalController.text = profile.bodyFatGoal?.toString() ?? '';
    muscleMassGoalController.text = profile.muscleMassGoal?.toString() ?? '';
    selectedBirthDate = profile.dateOfBirth;

    isInitialized = true;
  }

  void setGender(String gender) {
    selectedGender = gender;
  }

  void setBirthDate(DateTime? date) {
    selectedBirthDate = date;
  }

  Map<String, dynamic> getFormData() {
    return {
      'firstName': firstNameController.text.trim(),
      'lastName': lastNameController.text.trim(),
      'phoneNumber': phoneController.text.trim().isEmpty
          ? null
          : phoneController.text.trim(),
      'gender': selectedGender,
      'weightKg': double.tryParse(weightController.text.trim()),
      'heightCm': double.tryParse(heightController.text.trim()),
      'bodyFatPercent': double.tryParse(bodyFatController.text.trim()),
      'muscleMassKg': double.tryParse(muscleMassController.text.trim()),
      'weightGoal': double.tryParse(weightGoalController.text.trim()),
      'bodyFatGoal': double.tryParse(bodyFatGoalController.text.trim()),
      'muscleMassGoal': double.tryParse(muscleMassGoalController.text.trim()),
      'birthDate': selectedBirthDate,
    };
  }

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    weightController.dispose();
    heightController.dispose();
    bodyFatController.dispose();
    muscleMassController.dispose();
    weightGoalController.dispose();
    bodyFatGoalController.dispose();
    muscleMassGoalController.dispose();
  }
}
