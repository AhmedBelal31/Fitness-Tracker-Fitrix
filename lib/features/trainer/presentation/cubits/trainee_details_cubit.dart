import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/trainee_data.dart';
import '../../domain/repositories/trainer_repository.dart';

part 'trainee_details_state.dart';

class TraineeDetailsCubit extends Cubit<TraineeDetailsState>
    with SafeEmitMixin<TraineeDetailsState> {
  final TrainerRepository _repository;

  TraineeDetailsCubit(this._repository) : super(TraineeDetailsInitial());

  Future<void> loadTrainee(String traineeId) async {
    final requestId = nextRequestId();
    safeEmit(TraineeDetailsLoading());
    final result = await _repository.getTrainee(traineeId);
    if (!isCurrentRequest(requestId)) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TraineeDetailsError(failure.errorMessage));
    }, (trainee) => safeEmit(TraineeDetailsLoaded(trainee)));
  }

  Future<void> refresh(String traineeId) => loadTrainee(traineeId);
}
