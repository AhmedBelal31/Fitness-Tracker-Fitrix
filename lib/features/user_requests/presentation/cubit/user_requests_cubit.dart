import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/repo/user_requests_repository.dart';
import 'user_requests_state.dart';

class UserRequestsCubit extends Cubit<UserRequestsState>
    with SafeEmitMixin<UserRequestsState> {
  final UserRequestsRepository _repository;
  Timer? _debounceTimer;

  UserRequestsCubit(this._repository) : super(UserRequestsInitial());

  UserRequestsData _getCurrentData() {
    final current = state;
    return current is UserRequestsData ? current : const UserRequestsData();
  }

  Future<void> getReceivedRequests({
    int pageSize = 10,
    int pageNumber = 1,
  }) async {
    final requestId = nextRequestId();
    safeEmit(_getCurrentData().copyWith(isRequestsLoading: true));

    final result = await _repository.getReceivedRequests(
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
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(_getCurrentData().copyWith(error: failure.errorMessage));
    }, (_) => getReceivedRequests());
  }

  Future<void> rejectRequest(String requestId) async {
    final result = await _repository.rejectRequest(requestId);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(_getCurrentData().copyWith(error: failure.errorMessage));
    }, (_) => getReceivedRequests());
  }

  Future<void> sendRequest(String trainerId, {String? message}) async {
    final result = await _repository.sendRequest(trainerId, message: message);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(_getCurrentData().copyWith(error: failure.errorMessage));
    }, (_) => getAllTrainers());
  }

  void searchTrainers(
    String searchTerm, {
    int pageSize = 20,
    int pageNumber = 1,
  }) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (isClosed) return;
      _fetchTrainers(
        searchTerm: searchTerm,
        pageSize: pageSize,
        pageNumber: pageNumber,
      );
    });
  }

  Future<void> _fetchTrainers({
    String searchTerm = '',
    int pageSize = 20,
    int pageNumber = 1,
  }) async {
    final requestId = nextRequestId();
    safeEmit(_getCurrentData().copyWith(isTrainersLoading: true));

    final result = await _repository.getAllTrainers(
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
            isTrainersLoading: false,
            error: failure.errorMessage,
          ),
        );
      },
      (trainers) => safeEmit(
        _getCurrentData().copyWith(
          trainers: trainers,
          isTrainersLoading: false,
          error: null,
        ),
      ),
    );
  }

  Future<void> getAllTrainers({int pageSize = 20, int pageNumber = 1}) =>
      _fetchTrainers(
        searchTerm: '',
        pageSize: pageSize,
        pageNumber: pageNumber,
      );

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
