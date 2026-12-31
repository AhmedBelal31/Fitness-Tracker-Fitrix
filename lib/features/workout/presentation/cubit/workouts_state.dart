import '../../data/workout_session_model.dart';

//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//

abstract class WorkoutsState {}

class WorkoutsInitial extends WorkoutsState {}

class WorkoutsLoading extends WorkoutsState {}

class WorkoutsUpdating extends WorkoutsState {
  final WorkoutSessionModel currentSession;

  WorkoutsUpdating(this.currentSession);
}

class WorkoutHistoryLoaded extends WorkoutsState {
  final List<WorkoutSessionModel> sessions;

  WorkoutHistoryLoaded(this.sessions);
}

class WorkoutSessionLoaded extends WorkoutsState {
  final WorkoutSessionModel session;

  WorkoutSessionLoaded(this.session);
}

class ExerciseAddedToWorkout extends WorkoutsState {
  final WorkoutExerciseModel workoutExercise;

  ExerciseAddedToWorkout(this.workoutExercise);
}

class WorkoutSessionStarted extends WorkoutsState {
  final WorkoutSessionModel session;

  WorkoutSessionStarted(this.session);
}

class WorkoutSessionCompleted extends WorkoutsState {}

class SetAddedToExercise extends WorkoutsState {
  final ExerciseSetModel exerciseSet;

  SetAddedToExercise(this.exerciseSet);
}

class SetUpdated extends WorkoutsState {}

class WorkoutsError extends WorkoutsState {
  final String message;

  WorkoutsError(this.message);
}
