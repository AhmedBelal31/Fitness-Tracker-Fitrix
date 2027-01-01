import 'package:equatable/equatable.dart';
import '../../data/workout_session_model.dart';

abstract class WorkoutsState extends Equatable {
  const WorkoutsState();

  @override
  List<Object?> get props => [];
}

class WorkoutsInitial extends WorkoutsState {}

class WorkoutsLoading extends WorkoutsState {}

class WorkoutsUpdating extends WorkoutsState {
  final WorkoutSessionModel currentSession;

  const WorkoutsUpdating(this.currentSession);

  @override
  List<Object?> get props => [currentSession];
}

class WorkoutHistoryLoaded extends WorkoutsState {
  final List<WorkoutSessionModel> sessions;

  const WorkoutHistoryLoaded(this.sessions);

  @override
  List<Object?> get props => [sessions];
}

class WorkoutSessionLoaded extends WorkoutsState {
  final WorkoutSessionModel session;

  const WorkoutSessionLoaded(this.session);

  @override
  List<Object?> get props => [session];
}

class ExerciseAddedToWorkout extends WorkoutsState {
  final WorkoutExerciseModel workoutExercise;

  const ExerciseAddedToWorkout(this.workoutExercise);

  @override
  List<Object?> get props => [workoutExercise];
}

class WorkoutSessionStarted extends WorkoutsState {
  final WorkoutSessionModel session;

  const WorkoutSessionStarted(this.session);

  @override
  List<Object?> get props => [session];
}

class WorkoutSessionCompleted extends WorkoutsState {}

class SetAddedToExercise extends WorkoutsState {
  final ExerciseSetModel exerciseSet;

  const SetAddedToExercise(this.exerciseSet);

  @override
  List<Object?> get props => [exerciseSet];
}

class SetUpdated extends WorkoutsState {}

class WorkoutsError extends WorkoutsState {
  final String message;

  const WorkoutsError(this.message);

  @override
  List<Object?> get props => [message];
}
