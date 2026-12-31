import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class ForgotPasswordGlowOrb extends StatelessWidget {
  const ForgotPasswordGlowOrb({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 350,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            ColorsManager.darkPrimaryGreen.withValues(alpha: 0.05),
            ColorsManager.darkSecondaryGreen.withValues(alpha: 0.02),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}
