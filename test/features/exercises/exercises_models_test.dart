import 'package:fitrix/features/exercises/data/models/exercise_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ExerciseModel', () {
    test('maps int difficulty levels and safe defaults', () {
      final beginner = ExerciseModel.fromJson({
        'id': 'ex-1',
        'sectionId': 'sec-1',
        'name': 'Squat',
        'sectionName': 'Legs',
        'difficultyLevel': 1,
      });
      expect(beginner.difficultyLevel, 'Beginner');
      expect(beginner.isCustomExercise, isFalse);

      final advanced = ExerciseModel.fromJson({
        'difficultyLevel': 3,
        'isCustomExercise': true,
      });
      expect(advanced.difficultyLevel, 'Advanced');
      expect(advanced.id, '');
      expect(advanced.isCustomExercise, isTrue);

      final unknown = ExerciseModel.fromJson({'difficultyLevel': 99});
      expect(unknown.difficultyLevel, isNull);
    });
  });
}
