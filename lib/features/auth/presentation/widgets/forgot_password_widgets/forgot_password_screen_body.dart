import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/common_ui/widgets/custom_button.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/forget_password/forgot_password_cubit.dart';
import '../../cubits/forget_password/forgot_password_state.dart';
import '../login_widgets/animated_fitness_icon.dart';
import 'body/forgot_password_back_button.dart';
import 'body/forgot_password_glow_orb.dart';
import 'body/forgot_password_info_banner.dart';
import 'forgot_password_form.dart';

class ForgotPasswordScreenBody extends StatefulWidget {
  const ForgotPasswordScreenBody({super.key});

  @override
  State<ForgotPasswordScreenBody> createState() =>
      _ForgotPasswordScreenBodyState();
}

class _ForgotPasswordScreenBodyState extends State<ForgotPasswordScreenBody> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;
    context.read<ForgotPasswordCubit>().submit(_emailController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Scaffold(
      backgroundColor: ColorsManager.getScaffoldBackground(context),
      body: Container(
        decoration: BoxDecoration(
          gradient: ColorsManager.getBackgroundGradient(context),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              if (isDark)
                const Positioned(
                  top: -150,
                  left: -100,
                  child: ForgotPasswordGlowOrb(),
                ),
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 60),
                        const PulsingFitnessIcon(),
                        const SizedBox(height: 24),
                        Text(
                          s.forgotPasswordTitle,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: ColorsManager.getPrimaryText(context),
                            letterSpacing: 0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            s.forgotPasswordSubtitle,
                            style: TextStyle(
                              fontSize: 15,
                              color: ColorsManager.getSecondaryText(context),
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 32),
                        ForgotPasswordInfoBanner(isDark: isDark),
                        const SizedBox(height: 24),
                        ForgotPasswordForm(emailController: _emailController),
                        const SizedBox(height: 32),
                        BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                          builder: (context, state) {
                            return CustomButton(
                              text: s.sendResetLink,
                              icon: Icons.send,
                              isLoading: state.isLoading,
                              onPressed: state.isLoading ? null : _submit,
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.arrow_back,
                                size: 18,
                                color: primaryGreen,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                s.backToLogin,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: primaryGreen,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 16,
                left: 16,
                child: ForgotPasswordBackButton(isDark: isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
