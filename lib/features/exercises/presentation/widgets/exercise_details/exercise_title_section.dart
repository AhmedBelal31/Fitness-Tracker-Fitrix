import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/exercise_model.dart';
import '../exercise_details_widgets/animated_card_wrapper.dart';
import '../exercise_details_widgets/custom_badge.dart';

class ExerciseTitleSection extends StatelessWidget {
  final ExerciseModel exercise;
  final AnimationController controller;

  const ExerciseTitleSection({
    super.key,
    required this.exercise,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return AnimatedCardWrapper(
      controller: controller,
      index: 0,
      child: Row(
        children: [
          Expanded(
            child: Text(
              exercise.name,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
          ),
          if (exercise.isCustomExercise) CustomBadge(text: s.custom),
        ],
      ),
    );
  }
}
