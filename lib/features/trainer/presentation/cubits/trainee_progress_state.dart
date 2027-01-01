part of 'trainee_progress_cubit.dart';

abstract class TraineeProgressState extends Equatable {
  const TraineeProgressState();

  @override
  List<Object?> get props => [];
}

class TraineeProgressInitial extends TraineeProgressState {}

class TraineeProgressLoading extends TraineeProgressState {}

class TraineeProgressLoaded extends TraineeProgressState {
  final TraineeProgressData progress;

  const TraineeProgressLoaded(this.progress);

  @override
  List<Object?> get props => [progress];
}

class TraineeProgressError extends TraineeProgressState {
  final String message;

  const TraineeProgressError(this.message);

  @override
  List<Object?> get props => [message];
}
