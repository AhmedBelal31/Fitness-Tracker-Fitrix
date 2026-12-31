import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import 'animated_fitness_icon.dart';

//
//
//           l10n.signInToContinue,

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Column(
      children: [
        const PulsingFitnessIcon(),
        const SizedBox(height: 24),

        Text(
          l10n.welcomeBack,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
            letterSpacing: 0.5,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          l10n.signInToContinue,
          style: TextStyle(
            fontSize: 16,
            color: ColorsManager.getSecondaryText(context),
            letterSpacing: 0.3,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
