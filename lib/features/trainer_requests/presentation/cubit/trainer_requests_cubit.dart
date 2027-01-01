import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/repository/trainer_requests_repository.dart';
import 'trainer_requests_state.dart';

class TrainerRequestsCubit extends Cubit<TrainerRequestsState>
    with SafeEmitMixin<TrainerRequestsState> {
  final TrainerRequestsRepository _repository;
  Timer? _debounceTimer;

  TrainerRequestsCubit(this._repository) : super(TrainerRequestsInitial());

  TrainerRequestsData _getCurrentData() {
    final current = state;
    return current is TrainerRequestsData
        ? current
        : const TrainerRequestsData();
  }

  Future<void> getSentRequests({int pageSize = 10, int pageNumber = 1}) async {
    final requestId = nextRequestId();
    safeEmit(_getCurrentData().copyWith(isRequestsLoading: true));

    final result = await _repository.getSentRequests(
      pageSize: pageSize,
      pageNumber: pageNumber,
    );
    if (!isCurrentRequest(requestId)) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(
          _getCurrentData().copyWith(
            isRequestsLoading: false,
            error: failure.errorMessage,
          ),
        );
      },
      (requests) => safeEmit(
        _getCurrentData().copyWith(
          requests: requests,
          isRequestsLoading: false,
          error: null,
        ),
      ),
    );
  }

  Future<void> acceptRequest(String requestId) async {
    final result = await _repository.acceptRequest(requestId);
    if (isClosed) return;
    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(_getCurrentData().copyWith(error: failure.errorMessage));
      },
      (_) {
        getSentRequests();
        getAllTrainees();
      },
    );
  }

  Future<void> rejectRequest(String requestId) async {
    final result = await _repository.rejectRequest(requestId);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(_getCurrentData().copyWith(error: failure.errorMessage));
    }, (_) => getSentRequests());
  }

  void searchTrainees(
    String searchTerm, {
    int pageSize = 20,
    int pageNumber = 1,
  }) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (isClosed) return;
      _fetchTrainees(
        searchTerm: searchTerm,
        pageSize: pageSize,
        pageNumber: pageNumber,
      );
    });
  }

  Future<void> _fetchTrainees({
    String searchTerm = '',
    int pageSize = 20,
    int pageNumber = 1,
  }) async {
    final requestId = nextRequestId();
    safeEmit(_getCurrentData().copyWith(isTraineesLoading: true));

    final result = await _repository.getAllTrainees(
      searchTerm: searchTerm,
      pageSize: pageSize,
      pageNumber: pageNumber,
    );
    if (!isCurrentRequest(requestId)) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(
          _getCurrentData().copyWith(
            isTraineesLoading: false,
            error: failure.errorMessage,
          ),
        );
      },
      (trainees) => safeEmit(
        _getCurrentData().copyWith(
          trainees: trainees,
          isTraineesLoading: false,
          error: null,
        ),
      ),
    );
  }

  Future<void> getAllTrainees({int pageSize = 20, int pageNumber = 1}) =>
      _fetchTrainees(
        searchTerm: '',
        pageSize: pageSize,
        pageNumber: pageNumber,
      );

  Future<void> sendRequest(String traineeId, {String? message}) async {
    final result = await _repository.sendRequest(traineeId, message: message);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(_getCurrentData().copyWith(error: failure.errorMessage));
    }, (_) => getAllTrainees());
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
