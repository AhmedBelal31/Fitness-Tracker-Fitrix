import 'package:fitrix/features/trainer_requests/data/models/trainee_request_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TraineeRequest', () {
    test('evaluates pending, accepted, and rejected status getters', () {
      TraineeRequest make(int status) => TraineeRequest.fromJson({
        'requestId': 'r-1',
        'traineeId': 'u-1',
        'traineeFullName': 'Omar',
        'trainerId': 'tr-1',
        'trainerFullName': 'Coach',
        'status': status,
        'createdAtUtc': '2026-12-30T10:00:00Z',
      });

      expect(make(1).isPending, isTrue);
      expect(make(2).isAccepted, isTrue);
      expect(make(3).isRejected, isTrue);
    });
  });
}
