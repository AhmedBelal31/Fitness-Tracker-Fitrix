import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/get_it.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../../progress/presentation/cubit/progress_cubit.dart';
import '../../../progress/presentation/cubit/progress_state.dart';
import '../../data/models/exercise_model.dart';
import '../widgets/exercise_progress/exercise_progress_content.dart';
import '../widgets/exercise_progress/exercise_progress_error_view.dart';

class ExerciseProgressScreen extends StatelessWidget {
  final ExerciseModel exercise;

  const ExerciseProgressScreen({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<ProgressCubit>()..loadExerciseProgress(exercise.id),
      child: _ExerciseProgressView(exercise: exercise),
    );
  }
}

class _ExerciseProgressView extends StatelessWidget {
  final ExerciseModel exercise;

  const _ExerciseProgressView({required this.exercise});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          '${exercise.name} ${s.progress}',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: ColorsManager.getPrimaryText(context)),
      ),
      body: BlocBuilder<ProgressCubit, ProgressState>(
        builder: (context, state) {
          if (state is ExerciseProgressLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: ColorsManager.getPrimaryGreen(context),
              ),
            );
          }
          if (state is ExerciseProgressError) {
            return ExerciseProgressErrorView(
              message: state.message,
              onRetry: () => context.read<ProgressCubit>().loadExerciseProgress(
                exercise.id,
              ),
            );
          }
          if (state is ExerciseProgressLoaded) {
            return ExerciseProgressContent(state: state);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
