import 'package:flutter/material.dart';
import '../../../data/models/exercise_model.dart';
import 'card/custom_exercise_card_content.dart';
import 'card/custom_exercise_delete_dialog.dart';
import 'card/custom_exercise_dismiss_bg.dart';

class CustomExerciseCard extends StatelessWidget {
  final ExerciseModel exercise;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const CustomExerciseCard({
    super.key,
    required this.exercise,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(exercise.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        final confirmed = await showCustomExerciseDeleteDialog(context);
        if (confirmed == true) onDelete();
        return false;
      },
      background: const CustomExerciseDismissBg(),
      child: CustomExerciseCardContent(exercise: exercise, onTap: onTap),
    );
  }
}
