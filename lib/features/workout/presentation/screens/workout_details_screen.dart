import 'package:fitrix/core/di/get_it.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../exercises/presentation/cubit/sections_cubit.dart';
import '../../domain/entities/workout_session_entity.dart';
import '../cubit/workouts_cubit.dart';
import '../cubit/workouts_state.dart';
import '../widgets/add_exercise_bottom_sheet.dart';
import '../widgets/workout_details/workout_details_content.dart';
import '../widgets/workout_details/workout_details_empty_state.dart';
import '../widgets/workout_details/workout_details_fab.dart';
import '../widgets/workout_details/workout_details_snackbars.dart';
import '../widgets/workout_timer_manager.dart';

class WorkoutDetailsScreen extends StatefulWidget {
  final String workoutId;

  const WorkoutDetailsScreen({super.key, required this.workoutId});

  @override
  State<WorkoutDetailsScreen> createState() => _WorkoutDetailsScreenState();
}

class _WorkoutDetailsScreenState extends State<WorkoutDetailsScreen>
    with TickerProviderStateMixin {
  late final WorkoutTimerManager _timerManager;
  late final AnimationController _fabController;
  late final AnimationController _headerController;
  late final Animation<double> _fabScaleAnimation;
  WorkoutSessionEntity? _cachedWorkout;

  @override
  void initState() {
    super.initState();
    _timerManager = WorkoutTimerManager(workoutId: widget.workoutId)
      ..initialize();
    _fabController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _headerController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
    _fabScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fabController, curve: Curves.elasticOut),
    );
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) _fabController.forward();
    });
    _loadWorkoutDetails();
  }

  @override
  void dispose() {
    _timerManager.dispose();
    _fabController.dispose();
    _headerController.dispose();
    super.dispose();
  }

  void _loadWorkoutDetails() {
    context.read<WorkoutsCubit>().loadSessionById(widget.workoutId);
  }

  void _showAddExerciseOptions() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).cardTheme.color,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => di.get<SectionsCubit>()..loadSections()),
          BlocProvider.value(value: context.read<WorkoutsCubit>()),
        ],
        child: AddExerciseBottomSheet(
          workoutId: widget.workoutId,
          onExerciseAdded: _loadWorkoutDetails,
        ),
      ),
    );
  }

  WorkoutSessionEntity? _resolveWorkout(WorkoutsState state) {
    if (state is WorkoutSessionLoaded) return state.session;
    if (state is WorkoutsUpdating) return state.currentSession;
    return _cachedWorkout;
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      floatingActionButton: BlocBuilder<WorkoutsCubit, WorkoutsState>(
        buildWhen: (_, current) =>
            current is WorkoutSessionLoaded ||
            current is WorkoutSessionCompleted ||
            current is WorkoutsUpdating,
        builder: (_, state) {
          final workout = _resolveWorkout(state);
          if (workout != null && !workout.isCompleted) {
            return WorkoutDetailsFab(
              scaleAnimation: _fabScaleAnimation,
              onPressed: _showAddExerciseOptions,
            );
          }
          return const SizedBox.shrink();
        },
      ),
      body: BlocListener<WorkoutsCubit, WorkoutsState>(
        listenWhen: (_, current) =>
            current is WorkoutSessionStarted ||
            current is WorkoutSessionCompleted ||
            current is WorkoutsError,
        listener: (context, state) {
          if (state is WorkoutsError) {
            showWorkoutErrorSnackBar(context, state.message);
          } else if (state is WorkoutSessionStarted) {
            showWorkoutSuccessSnackBar(context, s.workout_started);
            _cachedWorkout = state.session;
          } else if (state is WorkoutSessionCompleted) {
            showWorkoutSuccessSnackBar(context, s.workout_completed_success);
            _loadWorkoutDetails();
          }
        },
        child: BlocBuilder<WorkoutsCubit, WorkoutsState>(
          buildWhen: (previous, current) {
            if (current is WorkoutSessionStarted ||
                current is WorkoutSessionCompleted ||
                current is SetAddedToExercise ||
                current is SetUpdated ||
                current is ExerciseAddedToWorkout) {
              return false;
            }
            if (current is WorkoutsLoading) {
              return previous is! WorkoutSessionLoaded &&
                  previous is! WorkoutsUpdating;
            }
            return true;
          },
          builder: (context, state) {
            if (state is WorkoutSessionLoaded) _cachedWorkout = state.session;
            if (state is WorkoutsLoading && _cachedWorkout == null) {
              return Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.getPrimaryGreen(context),
                ),
              );
            }
            final workout = _resolveWorkout(state);
            if (workout != null) {
              return WorkoutDetailsContent(
                workout: workout,
                workoutId: widget.workoutId,
                timerManager: _timerManager,
                headerAnimation: _headerController,
                isUpdating: state is WorkoutsUpdating,
              );
            }
            return const WorkoutDetailsEmptyState();
          },
        ),
      ),
    );
  }
}
