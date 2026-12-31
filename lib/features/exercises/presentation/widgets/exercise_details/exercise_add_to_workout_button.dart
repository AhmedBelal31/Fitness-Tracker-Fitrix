import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../workout/presentation/cubit/workouts_cubit.dart';
import '../../../../workout/presentation/cubit/workouts_state.dart';
import '../../../../workout/presentation/widgets/workout_session_selector.dart';
import '../../../data/models/exercise_model.dart';
import '../exercise_details_widgets/animated_card_wrapper.dart';
import 'exercise_details_snackbars.dart';

class ExerciseAddToWorkoutButton extends StatelessWidget {
  final ExerciseModel exercise;
  final AnimationController controller;
  final Animation<double> scaleAnimation;

  const ExerciseAddToWorkoutButton({
    super.key,
    required this.exercise,
    required this.controller,
    required this.scaleAnimation,
  });

  void _showWorkoutSessions(BuildContext context) {
    final cubit = context.read<WorkoutsCubit>();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).cardTheme.color,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => WorkoutSessionSelector(
        exercise: exercise,
        onSessionSelected: (sessionId) {
          cubit.addExerciseToWorkout(
            sessionId: sessionId,
            exerciseId: exercise.isCustomExercise ? null : exercise.id,
            customExerciseId: exercise.isCustomExercise ? exercise.id : null,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foregroundColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return AnimatedCardWrapper(
      controller: controller,
      index: 4,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: SizedBox(
          width: double.infinity,
          child: BlocConsumer<WorkoutsCubit, WorkoutsState>(
            listener: (context, state) {
              if (state is ExerciseAddedToWorkout) {
                Navigator.pop(context);
                showExerciseSuccessSnackBar(
                  context,
                  s.exercise_added_successfully,
                );
              }
              if (state is WorkoutsError) {
                showExerciseErrorSnackBar(
                  context,
                  formatExerciseErrorMessage(state.message, s),
                );
              }
            },
            builder: (context, state) {
              final isLoading = state is WorkoutsLoading;

              return ElevatedButton.icon(
                onPressed: isLoading
                    ? null
                    : () => _showWorkoutSessions(context),
                icon: isLoading
                    ? SizedBox(
                        width: 20.w,
                        height: 20.h,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: foregroundColor,
                        ),
                      )
                    : Icon(Icons.add_circle_outline, color: foregroundColor),
                label: Text(
                  isLoading ? s.adding : s.add_to_workout,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: foregroundColor,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsManager.getPrimaryGreen(context),
                  foregroundColor: foregroundColor,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  disabledBackgroundColor: ColorsManager.getPrimaryGreen(
                    context,
                  ).withValues(alpha: 0.6),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
