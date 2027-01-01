import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/exercise_model.dart';
import '../exercise_details_widgets/animated_card_wrapper.dart';
import '../exercise_details_widgets/quick_info_card.dart';

class ExerciseInfoCardsRow extends StatelessWidget {
  final ExerciseModel exercise;
  final AnimationController controller;

  const ExerciseInfoCardsRow({
    super.key,
    required this.exercise,
    required this.controller,
  });

  Color _difficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return ColorsManager.beginnerLevel;
      case 'intermediate':
        return ColorsManager.intermediateLevel;
      case 'advanced':
        return ColorsManager.advancedLevel;
      default:
        return ColorsManager.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return AnimatedCardWrapper(
      controller: controller,
      index: 1,
      child: Row(
        children: [
          if (exercise.difficultyLevel != null)
            Expanded(
              child: QuickInfoCard(
                icon: Icons.trending_up,
                title: s.difficulty,
                value: exercise.difficultyLevel!,
                color: _difficultyColor(exercise.difficultyLevel!),
                index: 0,
              ),
            ),
          if (exercise.equipment != null) ...[
            SizedBox(width: 12.w),
            Expanded(
              child: QuickInfoCard(
                icon: Icons.fitness_center,
                title: s.equipment,
                value: exercise.equipment!,
                color: ColorsManager.info,
                index: 1,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
