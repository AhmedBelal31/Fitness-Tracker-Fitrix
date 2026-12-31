import '../../data/models/trainee_request_model.dart';

//
//
//
//
//   TrainerRequestsData copyWith({
//     bool? isLoading,
//     String? error,
//   }) {
//
abstract class TrainerRequestsState {}

class TrainerRequestsInitial extends TrainerRequestsState {}

class TrainerRequestsData extends TrainerRequestsState {
  final List<TraineeRequest>? requests;
  final List<Trainee>? trainees;
  final bool isRequestsLoading;
  final bool isTraineesLoading;
  final String? error;

  TrainerRequestsData({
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
}
