import 'package:fitrix/features/notifications/data/models/notification_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NotificationModel', () {
    test(
      'maps valid type index and falls back to custom when out of range',
      () {
        final valid = NotificationModel.fromJson({
          'id': 'n-1',
          'title': 'Workout',
          'body': 'Time to train',
          'type': 1,
          'isRead': false,
          'createdAtUtc': '2026-12-30T10:00:00Z',
        });
        expect(valid.type, NotificationType.workout);
        expect(valid.isRead, isFalse);

        final fallback = NotificationModel.fromJson({
          'id': 'n-2',
          'title': 'Custom',
          'body': 'Hello',
          'type': 999,
          'isRead': true,
          'createdAtUtc': '2026-12-30T10:00:00Z',
        });
        expect(fallback.type, NotificationType.custom);
      },
    );
  });
}
