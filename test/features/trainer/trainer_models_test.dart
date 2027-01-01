import 'package:fitrix/features/trainer/data/models/trainee_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TraineeData', () {
    test('parses alias keys and defaults safely', () {
      final trainee = TraineeData.fromJson({
        'traineeId': 't-1',
        'firstName': 'Ali',
        'lastName': 'Hassan',
        'email': 'ali@example.com',
        'heightCm': 180,
        'totalWorkouts': 12,
      });

      expect(trainee.id, 't-1');
      expect(trainee.heightCm, 180.0);
      expect(trainee.completedWorkouts, 12);

      final empty = TraineeData.fromJson({});
      expect(empty.id, '');
      expect(empty.profile, isNull);
    });
  });
}
