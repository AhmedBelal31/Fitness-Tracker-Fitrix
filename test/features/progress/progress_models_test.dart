import 'package:fitrix/features/progress/data/models/goal_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GoalData', () {
    test('calculates decrease goal progress and remaining accurately', () {
      final goal = GoalData(
        title: 'Weight',
        startValue: 90,
        currentValue: 85,
        goalValue: 80,
        unit: 'kg',
        type: GoalType.decrease,
        icon: '⚖️',
      );

      expect(goal.progressPercentage, 50.0);
      expect(goal.remaining, 5.0);
      expect(goal.isAchieved, isFalse);
    });

    test('clamps achieved increase goal at 100%', () {
      final goal = GoalData(
        title: 'Muscle',
        startValue: 30,
        currentValue: 36,
        goalValue: 35,
        unit: 'kg',
        type: GoalType.increase,
        icon: '💪',
      );

      expect(goal.progressPercentage, 100.0);
      expect(goal.remaining, 0.0);
      expect(goal.isAchieved, isTrue);
    });
  });
}
