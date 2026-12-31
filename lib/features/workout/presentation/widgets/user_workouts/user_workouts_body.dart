import 'package:fitrix/core/helpers/snackbar_manager.dart';
import 'package:fitrix/core/routing/routes.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/workout/presentation/cubit/workouts_cubit.dart';
import 'package:fitrix/features/workout/presentation/cubit/workouts_state.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'user_workouts_empty_state.dart';
import 'user_workouts_filter_helper.dart';
import 'user_workouts_list_view.dart';

class UserWorkoutsBody extends StatelessWidget {
  final String selectedFilter;
  final DateTime? searchDate;
  final String? pendingNavigationSessionId;
  final Future<void> Function() onRefresh;
  final ValueChanged<String> onFilterSelected;
  final VoidCallback onReturnFromDetails;
  final VoidCallback onPendingNavigationHandled;

  const UserWorkoutsBody({
    super.key,
    required this.selectedFilter,
    required this.searchDate,
    required this.pendingNavigationSessionId,
    required this.onRefresh,
    required this.onFilterSelected,
    required this.onReturnFromDetails,
    required this.onPendingNavigationHandled,
  });

  void _onStateChanged(BuildContext context, WorkoutsState state) {
    if (state is WorkoutsError) {
      SnackBarManager.showError(context, state.message);
      if (pendingNavigationSessionId != null) {
        onPendingNavigationHandled();
      }
    } else if (state is WorkoutSessionLoaded &&
        pendingNavigationSessionId != null) {
      final sessionId = pendingNavigationSessionId;
      SnackBarManager.showSuccess(
        context,
        S.of(context).workout_session_created,
      );
      onPendingNavigationHandled();
      Navigator.pushNamed(
        context,
        Routes.workoutDetails,
        arguments: sessionId,
      ).then((_) => onReturnFromDetails());
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: ColorsManager.primaryGreen,
      child: BlocConsumer<WorkoutsCubit, WorkoutsState>(
        listenWhen: (_, current) =>
            current is WorkoutsError ||
            (current is WorkoutSessionLoaded &&
                pendingNavigationSessionId != null),
        listener: _onStateChanged,
        buildWhen: (previous, current) =>
            !(current is WorkoutsLoading &&
                pendingNavigationSessionId != null) &&
            !(current is WorkoutSessionLoaded &&
                pendingNavigationSessionId != null) &&
            current is! WorkoutsUpdating &&
            (current is WorkoutHistoryLoaded ||
                (current is WorkoutsLoading &&
                    previous is! WorkoutHistoryLoaded)),
        builder: (context, state) {
          if (state is WorkoutsLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: ColorsManager.primaryGreen,
              ),
            );
          }
          if (state is! WorkoutHistoryLoaded) {
            return UserWorkoutsEmptyState(isSearching: searchDate != null);
          }
          final workouts = filterUserWorkouts(
            sessions: state.sessions,
            selectedFilter: selectedFilter,
            searchDate: searchDate,
          );
          return UserWorkoutsListView(
            allSessions: state.sessions,
            filteredWorkouts: workouts,
            selectedFilter: selectedFilter,
            searchDate: searchDate,
            onFilterSelected: onFilterSelected,
            onReturnFromDetails: onReturnFromDetails,
          );
        },
      ),
    );
  }
}
