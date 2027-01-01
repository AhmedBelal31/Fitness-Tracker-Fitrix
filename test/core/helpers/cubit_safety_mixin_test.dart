import 'package:fitrix/core/helpers/cubit_safety_mixin.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestCubit extends Cubit<int> with SafeEmitMixin<int> {
  _TestCubit() : super(0);
}

void main() {
  group('SafeEmitMixin', () {
    test(
      'safeEmit updates state while open and is a no-op after close',
      () async {
        final cubit = _TestCubit();
        cubit.safeEmit(1);
        expect(cubit.state, 1);

        await cubit.close();
        cubit.safeEmit(2);
        expect(cubit.state, 1);
      },
    );

    test('cancels both CancelToken and CancelSignal on close', () async {
      final cubit = _TestCubit();
      final token = cubit.cancelToken;
      final signal = cubit.cancelSignal;
      expect(token.isCancelled, isFalse);
      expect(signal.isCancelled, isFalse);

      await cubit.close();
      expect(token.isCancelled, isTrue);
      expect(signal.isCancelled, isTrue);
    });

    test(
      'cancelActiveRequests cancels current and provides fresh tokens',
      () async {
        final cubit = _TestCubit();
        final oldToken = cubit.cancelToken;
        final oldSignal = cubit.cancelSignal;

        cubit.cancelActiveRequests('refresh');
        expect(oldToken.isCancelled, isTrue);
        expect(oldSignal.isCancelled, isTrue);
        expect(cubit.cancelToken.isCancelled, isFalse);
        expect(cubit.cancelSignal.isCancelled, isFalse);
        await cubit.close();
      },
    );

    test(
      'nextRequestId and isCurrentRequest discard stale responses',
      () async {
        final cubit = _TestCubit();
        final first = cubit.nextRequestId();
        final second = cubit.nextRequestId();

        expect(cubit.isCurrentRequest(first), isFalse);
        expect(cubit.isCurrentRequest(second), isTrue);

        await cubit.close();
        expect(cubit.isCurrentRequest(second), isFalse);
      },
    );
  });
}
