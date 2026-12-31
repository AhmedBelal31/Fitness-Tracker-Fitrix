import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cubit/workouts_cubit.dart';
import '../cubit/workouts_state.dart';
import 'add_set_dialog/add_set_form.dart';

class AddSetDialog extends StatelessWidget {
  final String sessionId;
  final String exerciseId;
  final int setNumber;
  final int? initialReps;
  final double? initialWeight;
  final int? initialRestTime;
  final String? initialNotes;
  final String? setId;
  final bool isEdit;
  final VoidCallback onSetAdded;

  const AddSetDialog({
    super.key,
    required this.sessionId,
    required this.exerciseId,
    required this.setNumber,
    this.initialReps,
    this.initialWeight,
    this.initialRestTime,
    this.initialNotes,
    this.setId,
    this.isEdit = false,
    required this.onSetAdded,
  });

  void _handleSubmit(
    BuildContext context, {
    required int reps,
    required double weightKg,
    int? restTimeSeconds,
    String? notes,
  }) {
    final currentSetId = setId;
    if (isEdit && currentSetId != null) {
      context.read<WorkoutsCubit>().updateExerciseSet(
        sessionId: sessionId,
        exerciseId: exerciseId,
        setId: currentSetId,
        setNumber: setNumber,
        reps: reps,
        weightKg: weightKg,
        restTimeSeconds: restTimeSeconds,
        notes: notes,
        isCompleted: true,
        isPersonalRecord: false,
      );
    } else {
      context.read<WorkoutsCubit>().addSetToExercise(
        sessionId: sessionId,
        exerciseId: exerciseId,
        setNumber: setNumber,
        reps: reps,
        weightKg: weightKg,
        restTimeSeconds: restTimeSeconds,
        notes: notes,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Theme.of(context).cardTheme.color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: BlocConsumer<WorkoutsCubit, WorkoutsState>(
        listener: (context, state) {
          if (state is SetAddedToExercise || state is SetUpdated) {
            onSetAdded();
          }
          if (state is WorkoutsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: AddSetForm(
                setNumber: setNumber,
                initialReps: initialReps,
                initialWeight: initialWeight,
                initialRestTime: initialRestTime,
                initialNotes: initialNotes,
                isEdit: isEdit,
                isLoading: state is WorkoutsLoading,
                onSubmit:
                    ({
                      required reps,
                      required weightKg,
                      restTimeSeconds,
                      notes,
                    }) => _handleSubmit(
                      context,
                      reps: reps,
                      weightKg: weightKg,
                      restTimeSeconds: restTimeSeconds,
                      notes: notes,
                    ),
              ),
            ),
          );
        },
      ),
    );
  }
}
