import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/home_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> with SafeEmitMixin<HomeState> {
  final HomeRepository _repository;

  HomeCubit(this._repository) : super(const HomeInitial());

  Future<void> loadUserDashboard() async {
    final requestId = nextRequestId();
    safeEmit(const HomeLoading());

    final result = await _repository.getUserDashboard();
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(HomeError(failure.errorMessage));
    }, (dashboard) => safeEmit(HomeLoaded(dashboard)));
  }

  Future<void> loadTrainees() async {
    final requestId = nextRequestId();
    safeEmit(const HomeLoading());

    final result = await _repository.getTrainees();
    if (!isCurrentRequest(requestId)) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(HomeError(failure.errorMessage));
      },
      (trainees) {
        if (trainees.isEmpty) {
          safeEmit(const HomeEmpty('No trainees found'));
        } else {
          safeEmit(TraineesLoaded(trainees));
        }
      },
    );
  }

  Future<void> refreshDashboard() async {
    final requestId = nextRequestId();
    if (state is HomeLoaded) {
      safeEmit(
        HomeRefreshing(currentDashboard: (state as HomeLoaded).dashboard),
      );
    } else {
      safeEmit(const HomeLoading());
    }

    final result = await _repository.getUserDashboard();
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(HomeError(failure.errorMessage));
    }, (dashboard) => safeEmit(HomeLoaded(dashboard)));
  }

  Future<void> refreshTrainees() async {
    final requestId = nextRequestId();
    if (state is TraineesLoaded) {
      safeEmit(
        HomeRefreshing(currentTrainees: (state as TraineesLoaded).trainees),
      );
    } else {
      safeEmit(const HomeLoading());
    }

    final result = await _repository.getTrainees();
    if (!isCurrentRequest(requestId)) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(HomeError(failure.errorMessage));
      },
      (trainees) {
        if (trainees.isEmpty) {
          safeEmit(const HomeEmpty('No trainees found'));
        } else {
          safeEmit(TraineesLoaded(trainees));
        }
      },
    );
  }

  void refresh() {
    if (state is HomeLoaded || state is HomeRefreshing) {
      loadUserDashboard();
    } else if (state is TraineesLoaded) {
      loadTrainees();
    }
  }

  void reset() => safeEmit(const HomeInitial());

  Future<void> loadTraineeDashboard(String traineeId) async {
    final requestId = nextRequestId();
    safeEmit(const HomeLoading());

    final result = await _repository.getTraineeDashboard(traineeId);
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(HomeError(failure.errorMessage));
    }, (dashboard) => safeEmit(HomeLoaded(dashboard)));
  }
}
