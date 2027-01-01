import 'package:fitrix/features/user_requests/data/user_request.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UserRequestResponse', () {
    test('defaults counts and empty requests list safely', () {
      final response = UserRequestResponse.fromJson({});

      expect(response.totalCount, 0);
      expect(response.pendingCount, 0);
      expect(response.requests, isEmpty);
    });
  });
}
