import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cancel_signal.dart';

mixin SafeEmitMixin<T> on Cubit<T> {
  CancelToken _cancelToken = CancelToken();
  CancelSignal _cancelSignal = CancelSignal();
  int _requestSequence = 0;

  CancelToken get cancelToken {
    if (_cancelToken.isCancelled) {
      _cancelToken = CancelToken();
    }
    return _cancelToken;
  }

  CancelSignal get cancelSignal {
    if (_cancelSignal.isCancelled) {
      _cancelSignal = CancelSignal();
    }
    return _cancelSignal;
  }

  void cancelActiveRequests([String reason = 'Cancelled']) {
    if (!_cancelToken.isCancelled) {
      _cancelToken.cancel(reason);
    }
    _cancelToken = CancelToken();
    _cancelSignal.cancel(reason);
    _cancelSignal = CancelSignal();
  }

  int nextRequestId() => ++_requestSequence;

  bool isCurrentRequest(int id) => !isClosed && id == _requestSequence;

  void safeEmit(T state) {
    if (!isClosed) emit(state);
  }

  @override
  Future<void> close() {
    if (!_cancelToken.isCancelled) {
      _cancelToken.cancel('Cubit closed');
    }
    _cancelSignal.cancel('Cubit closed');
    return super.close();
  }
}
