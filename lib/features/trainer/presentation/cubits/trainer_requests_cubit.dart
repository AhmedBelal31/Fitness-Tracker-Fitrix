import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/trainer_request.dart';
import '../../data/models/user_dto.dart';
import '../../domain/repositories/trainer_repository.dart';

part 'trainer_requests_state.dart';

class TrainerRequestsCubit extends Cubit<TrainerRequestsState>
    with SafeEmitMixin<TrainerRequestsState> {
  final TrainerRepository _repository;

  TrainerRequestsCubit(this._repository) : super(TrainerRequestsInitial());

  Future<void> loadReceivedRequests({
    int pageSize = 20,
    int pageNumber = 1,
  }) async {
    final requestId = nextRequestId();
    safeEmit(TrainerRequestsLoading());
    final result = await _repository.getReceivedRequests(
      pageSize: pageSize,
      pageNumber: pageNumber,
    );
    if (!isCurrentRequest(requestId)) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TrainerRequestsError(failure.errorMessage));
    }, (requests) => safeEmit(ReceivedRequestsLoaded(requests)));
  }

  Future<void> acceptRequest(String requestId) async {
    final result = await _repository.acceptRequest(requestId);
    if (isClosed) return;
    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(TrainerRequestsError(failure.errorMessage));
      },
      (_) =>
          safeEmit(const RequestActionSuccess('Request accepted successfully')),
    );
  }

  Future<void> rejectRequest(String requestId) async {
    final result = await _repository.rejectRequest(requestId);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TrainerRequestsError(failure.errorMessage));
    }, (_) => safeEmit(const RequestActionSuccess('Request rejected')));
  }

  Future<void> sendRequest({required String userId, String? message}) async {
    final result = await _repository.sendRequest(
      userId: userId,
      message: message,
    );
    if (isClosed) return;
    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(TrainerRequestsError(failure.errorMessage));
      },
      (_) => safeEmit(const RequestActionSuccess('Request sent successfully')),
    );
  }

  Future<void> getAllUsers({
    String? searchTerm,
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    final requestId = nextRequestId();
    safeEmit(TrainerRequestsLoading());
    final result = await _repository.getAllUsers(
      searchTerm: searchTerm,
      pageNumber: pageNumber,
      pageSize: pageSize,
    );
    if (!isCurrentRequest(requestId)) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TrainerRequestsError(failure.errorMessage));
    }, (users) => safeEmit(AllUsersLoaded(users)));
  }

  Future<void> cancelRequest(String requestId) async {
    final result = await _repository.cancelRequest(requestId);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(TrainerRequestsError(failure.errorMessage));
    }, (_) => safeEmit(const RequestActionSuccess('Request cancelled')));
  }

  void resetState() => safeEmit(TrainerRequestsInitial());
}
