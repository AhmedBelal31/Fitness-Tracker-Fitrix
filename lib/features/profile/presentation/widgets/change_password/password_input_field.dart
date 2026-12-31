import 'package:fitrix/core/common_ui/widgets/custom_text_field.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class PasswordInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData prefixIcon;
  final bool obscureText;
  final VoidCallback onToggleObscure;
  final FormFieldValidator<String>? validator;

  const PasswordInputField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    required this.obscureText,
    required this.onToggleObscure,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: label,
      hint: hint,
      obscureText: obscureText,
      prefixIcon: prefixIcon,
      suffixIcon: IconButton(
        icon: Icon(
          obscureText ? Icons.visibility_off : Icons.visibility,
          color: ColorsManager.getSecondaryText(context),
        ),
        onPressed: onToggleObscure,
      ),
      validator: validator,
    );
  }
}
