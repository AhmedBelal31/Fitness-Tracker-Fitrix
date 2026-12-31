import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../workout/presentation/cubit/workouts_cubit.dart';
import '../../../../workout/presentation/cubit/workouts_state.dart';
import 'trainee_workout_card.dart';

class TraineeWorkoutsTab extends StatelessWidget {
  final String traineeId;
  final String? navigatingToWorkoutId;
  final ValueChanged<String> onWorkoutTap;

  const TraineeWorkoutsTab({
    super.key,
    required this.traineeId,
    required this.navigatingToWorkoutId,
    required this.onWorkoutTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocBuilder<WorkoutsCubit, WorkoutsState>(
      buildWhen: (_, _) => navigatingToWorkoutId == null,
      builder: (context, state) {
        if (state is WorkoutsLoading) {
          return const Center(
            child: CircularProgressIndicator(color: ColorsManager.primaryGreen),
          );
        }

        if (state is WorkoutsError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64.sp,
                  color: ColorsManager.error,
                ),
                SizedBox(height: 16.h),
                Text(
                  state.message,
                  style: TextStyle(fontSize: 14.sp, color: ColorsManager.error),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: () => context
                      .read<WorkoutsCubit>()
                      .loadWorkoutHistoryForTrainee(traineeId: traineeId),
                  child: Text(s.retry),
                ),
              ],
            ),
          );
        }

        if (state is WorkoutHistoryLoaded) {
          if (state.sessions.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.fitness_center_outlined,
                    size: 64.sp,
                    color: ColorsManager.getSecondaryText(context),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    s.no_workouts_yet,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.getPrimaryText(context),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    s.create_first_workout_for_client,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: ColorsManager.getSecondaryText(context),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => context
                .read<WorkoutsCubit>()
                .loadWorkoutHistoryForTrainee(traineeId: traineeId),
            color: ColorsManager.getPrimaryGreen(context),
            child: ListView.builder(
              padding: EdgeInsets.all(20.w),
              itemCount: state.sessions.length,
              itemBuilder: (_, index) {
                final workout = state.sessions[index];
                return TraineeWorkoutCard(
                  workout: workout,
                  onTap: () => onWorkoutTap(workout.id),
                );
              },
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
