import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

class PasswordValidationState {
  final bool hasMinLength;
  final bool hasUppercase;
  final bool hasNumber;
  final bool hasSpecialChar;
  final bool passwordsMatch;

  const PasswordValidationState({
    this.hasMinLength = false,
    this.hasUppercase = false,
    this.hasNumber = false,
    this.hasSpecialChar = false,
    this.passwordsMatch = false,
  });

  factory PasswordValidationState.evaluate(String password, String confirm) {
    return PasswordValidationState(
      hasMinLength: password.length >= 6,
      hasUppercase: password.contains(RegExp(r'[A-Z]')),
      hasNumber: password.contains(RegExp(r'[0-9]')),
      hasSpecialChar: password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')),
      passwordsMatch: password.isNotEmpty && password == confirm,
    );
  }

  double get strength {
    var score = 0;
    if (hasMinLength) score++;
    if (hasUppercase) score++;
    if (hasNumber) score++;
    if (hasSpecialChar) score++;
    return score / 4;
  }

  Color get strengthColor {
    if (strength >= 0.75) return ColorsManager.success;
    if (strength >= 0.5) return ColorsManager.warning;
    return ColorsManager.error;
  }

  String strengthLabel(S s) {
    if (strength >= 0.75) return s.strong;
    if (strength >= 0.5) return s.medium;
    if (strength > 0) return s.weak;
    return s.very_weak;
  }

  String? validateCurrent(String? value, S s) =>
      (value == null || value.isEmpty) ? s.please_enter_current_password : null;

  String? validateNew(String? value, S s) {
    if (value == null || value.isEmpty) return s.please_enter_new_password;
    if (!hasMinLength) return s.password_must_be_at_least_6_characters;
    return null;
  }

  String? validateConfirm(String? value, String newPassword, S s) {
    if (value == null || value.isEmpty) return s.please_confirm_new_password;
    return value != newPassword ? s.passwords_do_not_match : null;
  }
}
