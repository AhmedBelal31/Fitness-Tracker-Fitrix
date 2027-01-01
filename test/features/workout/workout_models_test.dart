import 'package:fitrix/features/workout/data/workout_session_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WorkoutSessionModel', () {
    test('parses session JSON with empty exercises safely', () {
      final session = WorkoutSessionModel.fromJson({
        'id': 'ws-1',
        'clientProfileId': 'cp-1',
        'date': '2026-12-30T00:00:00.000Z',
        'isCompleted': false,
      });

      expect(session.id, 'ws-1');
      expect(session.clientProfileId, 'cp-1');
      expect(session.isCompleted, isFalse);
      expect(session.workoutExercises, isEmpty);
    });
  });
}
