part of 'trainer_requests_cubit.dart';

abstract class TrainerRequestsState extends Equatable {
  const TrainerRequestsState();

  @override
  List<Object?> get props => [];
}

class TrainerRequestsInitial extends TrainerRequestsState {}

class TrainerRequestsLoading extends TrainerRequestsState {}

class ReceivedRequestsLoaded extends TrainerRequestsState {
  final List<TrainerRequestResponse> requests;

  const ReceivedRequestsLoaded(this.requests);

  @override
  List<Object?> get props => [requests];
}

class AllUsersLoaded extends TrainerRequestsState {
  final List<UserDto> users;

  const AllUsersLoaded(this.users);

  @override
  List<Object?> get props => [users];
}

class TrainerRequestsError extends TrainerRequestsState {
  final String message;

  const TrainerRequestsError(this.message);

  @override
  List<Object?> get props => [message];
}

class RequestActionSuccess extends TrainerRequestsState {
  final String message;

  const RequestActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}
