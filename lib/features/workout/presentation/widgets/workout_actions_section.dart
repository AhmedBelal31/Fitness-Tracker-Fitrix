import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/workout_session_entity.dart';
import '../cubit/workouts_cubit.dart';
import 'workout_timer_manager.dart';

class WorkoutActionsSection extends StatelessWidget {
  final WorkoutSessionEntity workout;
  final String workoutId;
  final WorkoutTimerManager timerManager;

  const WorkoutActionsSection({
    super.key,
    required this.workout,
    required this.workoutId,
    required this.timerManager,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      builder: (context, value, _) {
        return Transform.scale(
          scale: value,
          child: AnimatedBuilder(
            animation: timerManager,
            builder: (context, _) {
              if (workout.isCompleted) {
                return _CompletedBadge(label: s.workout_completed);
              }
              if (!timerManager.isRunning) {
                return _StartWorkoutButton(
                  workoutId: workoutId,
                  timerManager: timerManager,
                  label: s.start_workout,
                );
              }
              return _CompleteWorkoutButton(
                workoutId: workoutId,
                timerManager: timerManager,
                label: '${timerManager.elapsedTime} - ${s.complete_workout}',
              );
            },
          ),
        );
      },
    );
  }
}

class _StartWorkoutButton extends StatelessWidget {
  final String workoutId;
  final WorkoutTimerManager timerManager;
  final String label;

  const _StartWorkoutButton({
    required this.workoutId,
    required this.timerManager,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? ColorsManager.darkScaffold : Colors.white;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () async {
          await timerManager.startWorkout();
          if (context.mounted) {
            context.read<WorkoutsCubit>().startWorkoutSession(workoutId);
          }
        },
        icon: Icon(Icons.play_arrow, color: foreground),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: foreground,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorsManager.getPrimaryGreen(context),
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }
}

class _CompleteWorkoutButton extends StatelessWidget {
  final String workoutId;
  final WorkoutTimerManager timerManager;
  final String label;

  const _CompleteWorkoutButton({
    required this.workoutId,
    required this.timerManager,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? ColorsManager.darkScaffold : Colors.white;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () async {
          await timerManager.stopWorkout();
          if (context.mounted) {
            context.read<WorkoutsCubit>().completeWorkoutSession(
              workoutId,
              null,
            );
          }
        },
        icon: Icon(Icons.check_circle, color: foreground),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: foreground,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorsManager.success,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }
}

class _CompletedBadge extends StatelessWidget {
  final String label;

  const _CompletedBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      decoration: BoxDecoration(
        color: ColorsManager.success.withValues(alpha: isDark ? 0.15 : 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: ColorsManager.success),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, color: ColorsManager.success),
          SizedBox(width: 8.w),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: ColorsManager.success,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
