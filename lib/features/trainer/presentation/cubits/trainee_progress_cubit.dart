import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/trainee_progress_data.dart';
import '../../domain/repositories/trainer_repository.dart';

part 'trainee_progress_state.dart';

class TraineeProgressCubit extends Cubit<TraineeProgressState>
    with SafeEmitMixin<TraineeProgressState> {
  final TrainerRepository _repository;

  TraineeProgressCubit(this._repository) : super(TraineeProgressInitial());

  Future<void> loadProgress({
    required String traineeId,
    int days = 30,
    String? sectionId,
  }) async {
    final requestId = nextRequestId();
    safeEmit(TraineeProgressLoading());
    final result = await _repository.getTraineeProgress(
      traineeId: traineeId,
      days: days,
      sectionId: sectionId,
    );
    if (!isCurrentRequest(requestId)) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TraineeProgressError(failure.errorMessage));
    }, (progress) => safeEmit(TraineeProgressLoaded(progress)));
  }
}
