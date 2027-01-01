part of 'trainee_details_cubit.dart';

abstract class TraineeDetailsState extends Equatable {
  const TraineeDetailsState();

  @override
  List<Object?> get props => [];
}

class TraineeDetailsInitial extends TraineeDetailsState {}

class TraineeDetailsLoading extends TraineeDetailsState {}

class TraineeDetailsLoaded extends TraineeDetailsState {
  final TraineeData trainee;

  const TraineeDetailsLoaded(this.trainee);

  @override
  List<Object?> get props => [trainee];
}

class TraineeDetailsError extends TraineeDetailsState {
  final String message;

  const TraineeDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
