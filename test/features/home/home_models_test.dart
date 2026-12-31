import 'package:fitrix/features/home/data/dashboard_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Home Models', () {
    test('DashboardModel parses nested lists and defaults safely', () {
      final model = DashboardModel.fromJson({
        'userId': 'u-1',
        'fullName': 'Ahmed',
        'personalRecords': [
          {
            'id': 'pr-1',
            'exerciseName': 'Bench Press',
            'recordType': '1RM',
            'value': 100,
            'achievedDate': '2026-12-01',
          },
        ],
        'recentWorkouts': [
          {
            'id': 'w-1',
            'date': '2026-12-30',
            'duration': 50,
            'exercises': ['Bench Press'],
            'totalSets': 4,
            'isCompleted': true,
          },
        ],
      });

      expect(model.role, 'User');
      expect(model.personalRecords?.single.value, 100.0);
      expect(model.recentWorkouts?.single.isCompleted, isTrue);

      final empty = DashboardModel.fromJson({});
      expect(empty.userId, '');
      expect(empty.personalRecords, isNull);
    });
  });
}
