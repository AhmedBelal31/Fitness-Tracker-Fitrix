import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/trainer_dashboard_data.dart';
import '../../domain/repositories/trainer_repository.dart';

part 'trainer_dashboard_state.dart';

class TrainerDashboardCubit extends Cubit<TrainerDashboardState>
    with SafeEmitMixin<TrainerDashboardState> {
  final TrainerRepository _repository;

  TrainerDashboardCubit(this._repository) : super(TrainerDashboardInitial());

  Future<void> loadDashboard() async {
    final requestId = nextRequestId();
    safeEmit(TrainerDashboardLoading());
    final result = await _repository.getDashboard();
    if (!isCurrentRequest(requestId)) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TrainerDashboardError(failure.errorMessage));
    }, (dashboard) => safeEmit(TrainerDashboardLoaded(dashboard)));
  }

  Future<void> refresh() => loadDashboard();
}
