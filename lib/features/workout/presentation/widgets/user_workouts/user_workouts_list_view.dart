import 'package:fitrix/core/routing/routes.dart';
import 'package:fitrix/features/workout/data/workout_session_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../workout_stats_row.dart';
import 'user_workout_card.dart';
import 'user_workouts_empty_state.dart';
import 'user_workouts_filter_chips.dart';
import 'user_workouts_search_bar.dart';

class UserWorkoutsListView extends StatelessWidget {
  final List<WorkoutSessionModel> allSessions;
  final List<WorkoutSessionModel> filteredWorkouts;
  final String selectedFilter;
  final DateTime? searchDate;
  final ValueChanged<String> onFilterSelected;
  final VoidCallback onReturnFromDetails;

  const UserWorkoutsListView({
    super.key,
    required this.allSessions,
    required this.filteredWorkouts,
    required this.selectedFilter,
    required this.searchDate,
    required this.onFilterSelected,
    required this.onReturnFromDetails,
  });

  @override
  Widget build(BuildContext context) {
    final activeDate = searchDate;
    final isSearching = activeDate != null;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(20.w),
      children: [
        if (activeDate != null)
          UserWorkoutsSearchBanner(
            searchDate: activeDate,
            resultCount: filteredWorkouts.length,
          )
        else
          WorkoutStatsRow(sessions: allSessions),
        SizedBox(height: 24.h),
        UserWorkoutsFilterChips(
          selectedFilter: selectedFilter,
          onSelected: onFilterSelected,
        ),
        SizedBox(height: 24.h),
        UserWorkoutsSectionHeader(
          isSearching: isSearching,
          count: filteredWorkouts.length,
        ),
        SizedBox(height: 16.h),
        if (filteredWorkouts.isEmpty)
          UserWorkoutsEmptyState(isSearching: isSearching)
        else
          for (final workout in filteredWorkouts)
            UserWorkoutCard(
              workout: workout,
              onTap: () => Navigator.pushNamed(
                context,
                Routes.workoutDetails,
                arguments: workout.id,
              ).then((_) => onReturnFromDetails()),
            ),
      ],
    );
  }
}
