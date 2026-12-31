import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';

class CelebrationConfetti extends StatelessWidget {
  final ConfettiController controller;
  final Alignment alignment;
  final double blastDirection;

  const CelebrationConfetti({
    super.key,
    required this.controller,
    required this.alignment,
    required this.blastDirection,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: ConfettiWidget(
        confettiController: controller,
        blastDirection: blastDirection,
        particleDrag: 0.05,
        emissionFrequency: 0.05,
        numberOfParticles: 25,
        gravity: 0.2,
        shouldLoop: false,
        colors: const [
          ColorsManager.primaryGreen,
          ColorsManager.secondaryGreen,
          ColorsManager.warning,
          ColorsManager.info,
          ColorsManager.success,
        ],
        strokeWidth: 2,
        strokeColor: Colors.white,
      ),
    );
  }
}
