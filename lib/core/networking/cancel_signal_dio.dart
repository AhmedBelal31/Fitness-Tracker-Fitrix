import 'package:dio/dio.dart';
import '../helpers/cancel_signal.dart';

extension CancelSignalDioX on CancelSignal {
  CancelToken toDioCancelToken() {
    final token = CancelToken();
    addListener(token.cancel);
    return token;
  }
}
