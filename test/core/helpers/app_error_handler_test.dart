import 'package:fitrix/core/helpers/app_error_handler.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppErrorHandler', () {
    FlutterExceptionHandler? previousFlutterHandler;
    bool Function(Object, StackTrace)? previousPlatformHandler;

    setUp(() {
      previousFlutterHandler = FlutterError.onError;
      previousPlatformHandler = PlatformDispatcher.instance.onError;
    });

    tearDown(() {
      FlutterError.onError = previousFlutterHandler;
      PlatformDispatcher.instance.onError = previousPlatformHandler;
    });

    test('forwards Flutter framework errors to reporter as fatal', () {
      Object? seenError;
      StackTrace? seenStack;
      bool? seenFatal;

      AppErrorHandler.install(
        reporter: (error, stackTrace, {required bool fatal}) {
          seenError = error;
          seenStack = stackTrace;
          seenFatal = fatal;
        },
      );

      final err = StateError('boom');
      final stack = StackTrace.current;
      FlutterError.onError?.call(
        FlutterErrorDetails(exception: err, stack: stack),
      );

      expect(seenError, err);
      expect(seenStack, stack);
      expect(seenFatal, isTrue);
    });

    test('forwards platform errors to reporter as fatal and marks handled', () {
      Object? seenError;
      StackTrace? seenStack;
      bool? seenFatal;

      AppErrorHandler.install(
        reporter: (error, stackTrace, {required bool fatal}) {
          seenError = error;
          seenStack = stackTrace;
          seenFatal = fatal;
        },
      );

      final err = ArgumentError('bad arg');
      final stack = StackTrace.current;
      final handled = PlatformDispatcher.instance.onError?.call(err, stack);

      expect(handled, isTrue);
      expect(seenError, err);
      expect(seenStack, stack);
      expect(seenFatal, isTrue);
    });
  });
}
