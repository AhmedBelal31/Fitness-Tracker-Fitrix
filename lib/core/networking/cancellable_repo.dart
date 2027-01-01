import 'package:dio/dio.dart';

mixin CancellableRepo {
  CancelToken _cancelToken = CancelToken();

  CancelToken get cancelToken {
    if (_cancelToken.isCancelled) {
      _cancelToken = CancelToken();
    }
    return _cancelToken;
  }

  void cancelRequests([String reason = 'Cancelled']) {
    if (!_cancelToken.isCancelled) {
      _cancelToken.cancel(reason);
    }
    _cancelToken = CancelToken();
  }
}
