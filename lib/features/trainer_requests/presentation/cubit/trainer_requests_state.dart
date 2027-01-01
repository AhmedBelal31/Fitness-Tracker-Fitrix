import 'package:equatable/equatable.dart';
import '../../data/models/trainee_request_model.dart';

abstract class TrainerRequestsState extends Equatable {
  const TrainerRequestsState();

  @override
  List<Object?> get props => [];
}

class TrainerRequestsInitial extends TrainerRequestsState {}

class TrainerRequestsData extends TrainerRequestsState {
  final List<TraineeRequest>? requests;
  final List<Trainee>? trainees;
  final bool isRequestsLoading;
  final bool isTraineesLoading;
  final String? error;

  const TrainerRequestsData({
    this.requests,
    this.trainees,
    this.isRequestsLoading = false,
    this.isTraineesLoading = false,
    this.error,
  });

  TrainerRequestsData copyWith({
    List<TraineeRequest>? requests,
    List<Trainee>? trainees,
    bool? isRequestsLoading,
    bool? isTraineesLoading,
    String? error,
  }) {
    return TrainerRequestsData(
      requests: requests ?? this.requests,
      trainees: trainees ?? this.trainees,
      isRequestsLoading: isRequestsLoading ?? this.isRequestsLoading,
      isTraineesLoading: isTraineesLoading ?? this.isTraineesLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    requests,
    trainees,
    isRequestsLoading,
    isTraineesLoading,
    error,
  ];
}
