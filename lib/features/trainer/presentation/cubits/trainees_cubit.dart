import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/repositories/trainer_repository.dart';
import 'trainees_states.dart';

class TraineesCubit extends Cubit<TraineesState>
    with SafeEmitMixin<TraineesState> {
  final TrainerRepository _repository;

  TraineesCubit(this._repository) : super(TraineesInitial());

  Future<void> loadTrainees() async {
    final requestId = nextRequestId();
    safeEmit(TraineesLoading());
    final result = await _repository.getTrainees();
    if (!isCurrentRequest(requestId)) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TraineesError(failure.errorMessage));
    }, (trainees) => safeEmit(TraineesLoaded(trainees)));
  }

  Future<void> removeTrainee(String traineeId) async {
    final result = await _repository.removeTrainee(traineeId);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TraineesError(failure.errorMessage));
    }, (_) => loadTrainees());
  }
}
