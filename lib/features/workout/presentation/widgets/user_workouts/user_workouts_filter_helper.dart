import '../../../data/workout_session_model.dart';

List<WorkoutSessionModel> filterUserWorkouts({
  required List<WorkoutSessionModel> sessions,
  required String selectedFilter,
  DateTime? searchDate,
}) {
  Iterable<WorkoutSessionModel> filtered = sessions;

  if (searchDate != null) {
    final targetDay = DateTime(
      searchDate.year,
      searchDate.month,
      searchDate.day,
    );
    filtered = filtered.where((workout) {
      final workoutDay = DateTime(
        workout.date.year,
        workout.date.month,
        workout.date.day,
      );
      return workoutDay == targetDay;
    });
  }

  final now = DateTime.now();
  return switch (selectedFilter) {
    'completed' => filtered.where((s) => s.isCompleted).toList(),
    'in_progress' => filtered.where((s) => !s.isCompleted).toList(),
    'today' =>
      filtered
          .where(
            (s) =>
                s.date.year == now.year &&
                s.date.month == now.month &&
                s.date.day == now.day,
          )
          .toList(),
    'week' =>
      filtered
          .where(
            (s) =>
                s.date.isAfter(now.subtract(Duration(days: now.weekday - 1))),
          )
          .toList(),
    'month' =>
      filtered
          .where((s) => s.date.year == now.year && s.date.month == now.month)
          .toList(),
    _ => filtered.toList(),
  };
}

int countWorkoutSets(WorkoutSessionModel workout) => workout.workoutExercises
    .fold(0, (total, exercise) => total + exercise.sets.length);
