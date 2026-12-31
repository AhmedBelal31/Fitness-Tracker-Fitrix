import 'package:fitrix/core/networking/cancellable_repo.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestRepo with CancellableRepo {}

void main() {
  group('CancellableRepo', () {
    test('each instance owns an independent CancelToken', () {
      final first = _TestRepo();
      final second = _TestRepo();

      expect(identical(first.cancelToken, second.cancelToken), isFalse);

      first.cancelRequests('screen disposed');

      expect(second.cancelToken.isCancelled, isFalse);
    });

    test('cancelRequests cancels active token and issues a fresh one', () {
      final repo = _TestRepo();
      final previousToken = repo.cancelToken;

      repo.cancelRequests('refresh');

      expect(previousToken.isCancelled, isTrue);
      expect(repo.cancelToken.isCancelled, isFalse);
      expect(identical(previousToken, repo.cancelToken), isFalse);
    });
  });
}
