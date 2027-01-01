import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/workout/domain/entities/exercise_set_entity.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../workout_detail_widgets.dart';

class WorkoutExerciseSetsList extends StatelessWidget {
  final List<ExerciseSetEntity> sortedSets;
  final bool isWorkoutCompleted;
  final ValueChanged<ExerciseSetEntity> onEditSet;

  const WorkoutExerciseSetsList({
    super.key,
    required this.sortedSets,
    required this.isWorkoutCompleted,
    required this.onEditSet,
  });

  @override
  Widget build(BuildContext context) {
    if (sortedSets.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(16.h),
          child: Text(
            S.of(context).no_sets_yet,
            style: TextStyle(
              fontSize: 12,
              color: ColorsManager.getSecondaryText(context),
            ),
          ),
        ),
      );
    }

    return Column(
      children: sortedSets.asMap().entries.map((entry) {
        final set = entry.value;
        return SetRow(
          setNumber: entry.key + 1,
          reps: set.reps,
          weight: set.weightKg,
          isCompleted: set.isCompleted,
          isPersonalRecord: set.isPersonalRecord,
          onTap: isWorkoutCompleted ? null : () => onEditSet(set),
        );
      }).toList(),
    );
  }
}
