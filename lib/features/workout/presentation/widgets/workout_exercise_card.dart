import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/exercise_set_entity.dart';
import '../../domain/entities/workout_exercise_entity.dart';
import 'add_set_dialog.dart';
import 'workout_exercise_card/workout_exercise_header.dart';
import 'workout_exercise_card/workout_exercise_sets_list.dart';

class WorkoutExerciseCard extends StatelessWidget {
  final WorkoutExerciseEntity workoutExercise;
  final String workoutId;
  final bool isWorkoutCompleted;

  const WorkoutExerciseCard({
    super.key,
    required this.workoutExercise,
    required this.workoutId,
    required this.isWorkoutCompleted,
  });

  List<ExerciseSetEntity> _sortedSets() =>
      List<ExerciseSetEntity>.from(workoutExercise.sets)
        ..sort((a, b) => a.setNumber.compareTo(b.setNumber));

  void _showAddSetDialog(
    BuildContext context,
    List<ExerciseSetEntity> sortedSets,
  ) {
    final nextSetNumber = sortedSets.isEmpty
        ? 1
        : sortedSets.last.setNumber + 1;
    showDialog(
      context: context,
      builder: (dialogContext) => AddSetDialog(
        sessionId: workoutId,
        exerciseId: workoutExercise.id,
        setNumber: nextSetNumber,
        onSetAdded: () => Navigator.pop(dialogContext),
      ),
    );
  }

  void _showEditSetDialog(BuildContext context, ExerciseSetEntity set) {
    showDialog(
      context: context,
      builder: (dialogContext) => AddSetDialog(
        sessionId: workoutId,
        exerciseId: workoutExercise.id,
        setNumber: set.setNumber,
        initialReps: set.reps,
        initialWeight: set.weightKg,
        initialRestTime: set.restTimeSeconds,
        initialNotes: set.notes,
        setId: set.id,
        isEdit: true,
        onSetAdded: () => Navigator.pop(dialogContext),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sortedSets = _sortedSets();

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WorkoutExerciseHeader(
            workoutExercise: workoutExercise,
            isWorkoutCompleted: isWorkoutCompleted,
            onAddSet: () => _showAddSetDialog(context, sortedSets),
          ),
          SizedBox(height: 12.h),
          WorkoutExerciseSetsList(
            sortedSets: sortedSets,
            isWorkoutCompleted: isWorkoutCompleted,
            onEditSet: (set) => _showEditSetDialog(context, set),
          ),
        ],
      ),
    );
  }
}
