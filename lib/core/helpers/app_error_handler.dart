import 'package:flutter/foundation.dart';
import '../common_ui/widgets/app_logger.dart';

typedef ErrorReporter =
    void Function(Object error, StackTrace? stackTrace, {required bool fatal});

class AppErrorHandler {
  static void install({ErrorReporter? reporter}) {
    FlutterError.onError = (details) {
      if (kDebugMode) {
        FlutterError.presentError(details);
      }
      AppLogger.e(
        'Unhandled Flutter framework error',
        error: details.exception,
        stackTrace: details.stack,
      );
      reporter?.call(details.exception, details.stack, fatal: true);
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      AppLogger.e('Unhandled platform error', error: error, stackTrace: stack);
      reporter?.call(error, stack, fatal: true);
      return true;
    };
  }
}
