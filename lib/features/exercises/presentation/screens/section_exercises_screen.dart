import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../../workout/presentation/cubit/workouts_cubit.dart';
import '../../../workout/presentation/cubit/workouts_state.dart';
import '../cubit/exercises_cubit.dart';
import '../widgets/exercises_list_section.dart';
import '../widgets/search_and_filters_section.dart';
import '../widgets/section_app_bar.dart';
import '../widgets/section_exercises/section_exercises_fab.dart';
import '../widgets/section_exercises/section_exercises_snackbar.dart';

class SectionExercisesScreen extends StatefulWidget {
  final String sectionId;
  final String sectionName;
  final String? workoutId;

  const SectionExercisesScreen({
    required this.sectionId,
    required this.sectionName,
    this.workoutId,
    super.key,
  });

  @override
  State<SectionExercisesScreen> createState() => _SectionExercisesScreenState();
}

class _SectionExercisesScreenState extends State<SectionExercisesScreen>
    with TickerProviderStateMixin {
  String _searchQuery = '';
  String _filterDifficulty = 'all';
  String _sortBy = 'none';
  String? _lastNotificationId;

  bool get isAddingToWorkout => widget.workoutId != null;

  @override
  void initState() {
    super.initState();
    _loadExercises();
  }

  void _loadExercises() {
    context.read<ExercisesCubit>().loadExercisesBySection(
      sectionId: widget.sectionId,
      searchTerm: _searchQuery.isEmpty ? null : _searchQuery,
      difficulty: _filterDifficulty == 'all' ? null : _filterDifficulty,
    );
  }

  void _notify(String message, Color color, IconData icon) {
    if (_lastNotificationId == message) return;
    _lastNotificationId = message;
    showSectionExercisesSnackBar(
      context: context,
      message: message,
      backgroundColor: color,
      icon: icon,
      onCleared: () {
        if (mounted) _lastNotificationId = null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocListener<WorkoutsCubit, WorkoutsState>(
      listenWhen: (previous, current) =>
          previous.runtimeType != current.runtimeType &&
          (current is ExerciseAddedToWorkout || current is WorkoutsError),
      listener: (context, state) {
        if (state is ExerciseAddedToWorkout) {
          _notify(
            s.exercise_added_successfully,
            ColorsManager.success,
            Icons.check_circle,
          );
        } else if (state is WorkoutsError) {
          _notify(state.message, ColorsManager.error, Icons.error);
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: CustomScrollView(
          slivers: [
            SectionAppBar(
              sectionName: widget.sectionName,
              isAddingToWorkout: isAddingToWorkout,
              vsync: this,
            ),
            SliverToBoxAdapter(
              child: SearchAndFiltersSection(
                onSearchChanged: (query) {
                  setState(() => _searchQuery = query);
                  _loadExercises();
                },
                onFilterChanged: (difficulty) {
                  setState(() => _filterDifficulty = difficulty);
                  _loadExercises();
                },
                currentFilter: _filterDifficulty,
                currentSort: _sortBy,
                onSortChanged: (sortBy) => setState(() => _sortBy = sortBy),
                isAddingToWorkout: isAddingToWorkout,
              ),
            ),
            ExercisesListSection(
              sortBy: _sortBy,
              isAddingToWorkout: isAddingToWorkout,
              workoutId: widget.workoutId,
            ),
          ],
        ),
        floatingActionButton: !isAddingToWorkout
            ? SectionExercisesFab(
                sectionId: widget.sectionId,
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    Routes.createCustomExercise,
                    arguments: widget.sectionId,
                  ).then((_) {
                    if (mounted) _loadExercises();
                  });
                },
              )
            : null,
      ),
    );
  }
}
