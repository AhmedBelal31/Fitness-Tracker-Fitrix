import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/exercises/data/models/exercise_model.dart';
import 'package:fitrix/features/home/presentation/widgets/custom_exercise_widgets/custom_exercises_list.dart';
import 'package:flutter/material.dart';

import '../custom_exercise_widgets/empty_exercises_state.dart';

class CustomExercisesContent extends StatelessWidget {
  final List<ExerciseModel>? exercises;
  final bool isLoading;
  final bool hasFilters;
  final VoidCallback onCreateTap;
  final VoidCallback onClearFilters;
  final ValueChanged<ExerciseModel> onExerciseTap;
  final ValueChanged<String> onExerciseDelete;
  final VoidCallback onRefresh;
  final AnimationController animationController;

  const CustomExercisesContent({
    super.key,
    required this.exercises,
    required this.isLoading,
    required this.hasFilters,
    required this.onCreateTap,
    required this.onClearFilters,
    required this.onExerciseTap,
    required this.onExerciseDelete,
    required this.onRefresh,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: ColorsManager.getPrimaryGreen(context),
        ),
      );
    }

    final items = exercises;
    if (items == null || items.isEmpty) {
      return EmptyExercisesState(
        onCreateTap: onCreateTap,
        hasFilters: hasFilters,
        onClearFilters: onClearFilters,
      );
    }

    return CustomExercisesList(
      exercises: items,
      onExerciseTap: onExerciseTap,
      onExerciseDelete: onExerciseDelete,
      onRefresh: onRefresh,
      animationController: animationController,
    );
  }
}
