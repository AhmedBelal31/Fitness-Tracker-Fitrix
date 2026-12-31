import 'package:fitrix/features/exercises/data/models/exercise_model.dart';
import 'package:fitrix/features/exercises/presentation/cubit/custom_exercises_state.dart';
import 'package:fitrix/features/home/presentation/widgets/custom_exercise_widgets/custom_exercises_filter_chips.dart';
import 'package:fitrix/features/home/presentation/widgets/custom_exercise_widgets/custom_exercises_header.dart';
import 'package:fitrix/features/home/presentation/widgets/custom_exercise_widgets/custom_exercises_search_bar.dart';
import 'package:fitrix/features/home/presentation/widgets/custom_exercise_widgets/deleting_overlay.dart';
import 'package:flutter/material.dart';

import 'custom_exercises_content.dart';

class CustomExercisesBody extends StatelessWidget {
  final CustomExercisesState state;
  final TextEditingController searchController;
  final String searchQuery;
  final String? selectedDifficulty;
  final AnimationController animationController;
  final VoidCallback onBackPressed;
  final ValueChanged<String> onSearch;
  final ValueChanged<String?> onFilterChanged;
  final VoidCallback onCreateTap;
  final VoidCallback onClearFilters;
  final ValueChanged<ExerciseModel> onExerciseTap;
  final ValueChanged<String> onExerciseDelete;
  final VoidCallback onRefresh;

  const CustomExercisesBody({
    super.key,
    required this.state,
    required this.searchController,
    required this.searchQuery,
    required this.selectedDifficulty,
    required this.animationController,
    required this.onBackPressed,
    required this.onSearch,
    required this.onFilterChanged,
    required this.onCreateTap,
    required this.onClearFilters,
    required this.onExerciseTap,
    required this.onExerciseDelete,
    required this.onRefresh,
  });

  List<ExerciseModel>? _resolveExercises() {
    final exercises = switch (state) {
      CustomExercisesLoaded(:final exercises) => exercises,
      CustomExercisesDeleting(:final exercises) => exercises,
      CustomExercisesError(:final exercises) => exercises,
      _ => null,
    };
    if (exercises == null || searchQuery.isEmpty) return exercises;
    return exercises
        .where(
          (exercise) =>
              exercise.name.toLowerCase().contains(searchQuery) ||
              exercise.sectionName.toLowerCase().contains(searchQuery),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = state is CustomExercisesLoading;
    final isDeleting = state is CustomExercisesDeleting;

    return Stack(
      children: [
        Column(
          children: [
            CustomExercisesHeader(onBackPressed: onBackPressed),
            CustomExercisesSearchBar(
              controller: searchController,
              onSearch: onSearch,
            ),
            CustomExercisesFilterChips(
              selectedDifficulty: selectedDifficulty,
              onFilterChanged: onFilterChanged,
            ),
            Expanded(
              child: CustomExercisesContent(
                exercises: _resolveExercises(),
                isLoading: isLoading,
                hasFilters:
                    searchQuery.isNotEmpty || selectedDifficulty != null,
                onCreateTap: onCreateTap,
                onClearFilters: onClearFilters,
                onExerciseTap: onExerciseTap,
                onExerciseDelete: onExerciseDelete,
                onRefresh: onRefresh,
                animationController: animationController,
              ),
            ),
          ],
        ),
        if (isDeleting) const DeletingOverlay(),
      ],
    );
  }
}
