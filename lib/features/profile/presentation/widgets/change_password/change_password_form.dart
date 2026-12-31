import 'package:fitrix/core/common_ui/widgets/custom_button.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'change_password_chrome.dart';
import 'password_input_field.dart';
import 'password_strength_widgets.dart';
import 'password_validation_state.dart';

class ChangePasswordForm extends StatefulWidget {
  final AnimationController controller;
  final bool isLoading;
  final void Function({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  })
  onSubmit;

  const ChangePasswordForm({
    super.key,
    required this.controller,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  PasswordValidationState _validation = const PasswordValidationState();

  @override
  void initState() {
    super.initState();
    _newController.addListener(_revalidate);
    _confirmController.addListener(_revalidate);
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _revalidate() {
    setState(() {
      _validation = PasswordValidationState.evaluate(
        _newController.text,
        _confirmController.text,
      );
    });
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSubmit(
      currentPassword: _currentController.text,
      newPassword: _newController.text,
      confirmPassword: _confirmController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ChangePasswordAnimatedItem(
            controller: widget.controller,
            index: 0,
            child: PasswordInputField(
              controller: _currentController,
              label: s.current_password,
              hint: s.please_enter_current_password,
              prefixIcon: Icons.lock_outline,
              obscureText: _obscureCurrent,
              onToggleObscure: () =>
                  setState(() => _obscureCurrent = !_obscureCurrent),
              validator: (v) => _validation.validateCurrent(v, s),
            ),
          ),
          SizedBox(height: 24.h),
          ChangePasswordAnimatedItem(
            controller: widget.controller,
            index: 1,
            child: PasswordInputField(
              controller: _newController,
              label: s.new_password,
              hint: s.please_confirm_new_password,
              prefixIcon: Icons.vpn_key,
              obscureText: _obscureNew,
              onToggleObscure: () => setState(() => _obscureNew = !_obscureNew),
              validator: (v) => _validation.validateNew(v, s),
            ),
          ),
          SizedBox(height: 16.h),
          if (_newController.text.isNotEmpty)
            PasswordStrengthIndicator(
              strength: _validation.strength,
              label: _validation.strengthLabel(s),
              color: _validation.strengthColor,
            ),
          SizedBox(height: 24.h),
          ChangePasswordAnimatedItem(
            controller: widget.controller,
            index: 2,
            child: PasswordInputField(
              controller: _confirmController,
              label: s.confirm_new_password,
              hint: s.please_confirm_new_password,
              prefixIcon: Icons.check_circle_outline,
              obscureText: _obscureConfirm,
              onToggleObscure: () =>
                  setState(() => _obscureConfirm = !_obscureConfirm),
              validator: (v) =>
                  _validation.validateConfirm(v, _newController.text, s),
            ),
          ),
          SizedBox(height: 16.h),
          ChangePasswordAnimatedItem(
            controller: widget.controller,
            index: 3,
            child: PasswordRequirementsCard(
              hasMinLength: _validation.hasMinLength,
              hasUppercase: _validation.hasUppercase,
              hasNumber: _validation.hasNumber,
              hasSpecialChar: _validation.hasSpecialChar,
              showMatch: _confirmController.text.isNotEmpty,
              passwordsMatch: _validation.passwordsMatch,
            ),
          ),
          SizedBox(height: 32.h),
          ChangePasswordAnimatedItem(
            controller: widget.controller,
            index: 4,
            child: CustomButton(
              text: s.change_password,
              isLoading: widget.isLoading,
              onPressed: widget.isLoading ? null : _handleSubmit,
            ),
          ),
        ],
      ),
    );
  }
}
