import 'package:equatable/equatable.dart';
import '../../data/trainer.dart';
import '../../data/user_request.dart';

abstract class UserRequestsState extends Equatable {
  const UserRequestsState();

  @override
  List<Object?> get props => [];
}

class UserRequestsInitial extends UserRequestsState {}

class UserRequestsData extends UserRequestsState {
  final List<UserRequest>? requests;
  final List<Trainer>? trainers;
  final bool isRequestsLoading;
  final bool isTrainersLoading;
  final String? error;

  const UserRequestsData({
    this.requests,
    this.trainers,
    this.isRequestsLoading = false,
    this.isTrainersLoading = false,
    this.error,
  });

  UserRequestsData copyWith({
    List<UserRequest>? requests,
    List<Trainer>? trainers,
    bool? isRequestsLoading,
    bool? isTrainersLoading,
    String? error,
  }) {
    return UserRequestsData(
      requests: requests ?? this.requests,
      trainers: trainers ?? this.trainers,
      isRequestsLoading: isRequestsLoading ?? this.isRequestsLoading,
      isTrainersLoading: isTrainersLoading ?? this.isTrainersLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    requests,
    trainers,
    isRequestsLoading,
    isTrainersLoading,
    error,
  ];
}
