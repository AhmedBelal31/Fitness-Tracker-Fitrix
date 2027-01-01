import 'package:fitrix/core/common_ui/widgets/error_screen.dart';
import 'package:fitrix/core/di/get_it.dart';
import 'package:fitrix/core/helpers/notification_service.dart';
import 'package:fitrix/core/routing/app_router.dart';
import 'package:fitrix/core/routing/routes.dart';
import 'package:fitrix/features/home/presentation/cubit/achievements_cubit.dart';
import 'package:fitrix/features/profile/presentation/cubits/change_password_cubit/change_password_cubit.dart';
import 'package:fitrix/features/profile/presentation/cubits/notifications_cubit/notifications_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeNotificationService implements NotificationService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('AppRouter & DI lifecycles', () {
    setUp(() async {
      await di.reset();
    });

    tearDown(() async {
      await di.reset();
    });

    testWidgets(
      'returns ErrorScreen when route arguments are missing or invalid',
      (tester) async {
        await tester.pumpWidget(const SizedBox());
        final context = tester.element(find.byType(SizedBox));
        final router = AppRouter();
        const parameterizedRoutes = [
          Routes.exerciseDetails,
          Routes.createCustomExercise,
          Routes.workoutDetails,
          Routes.exerciseProgress,
          Routes.notificationDetails,
          Routes.traineeDetails,
          Routes.createWorkoutForClient,
          Routes.chat,
          Routes.sectionExercises,
        ];

        for (final routeName in parameterizedRoutes) {
          final route = router.generateRoute(RouteSettings(name: routeName));
          expect(route, isA<MaterialPageRoute<dynamic>>());
          final widget = (route as MaterialPageRoute<dynamic>).builder(context);
          expect(widget, isA<ErrorScreen>(), reason: 'Route $routeName');
        }
      },
    );

    test('route-scoped Cubits are registered as factories', () async {
      await setupServiceLocator();
      di.unregister<NotificationService>();
      di.registerLazySingleton<NotificationService>(
        () => _FakeNotificationService(),
      );

      final cp1 = di<ChangePasswordCubit>();
      final cp2 = di<ChangePasswordCubit>();
      expect(identical(cp1, cp2), isFalse);
      await cp1.close();
      await cp2.close();

      final ach1 = di<AchievementsCubit>();
      final ach2 = di<AchievementsCubit>();
      expect(identical(ach1, ach2), isFalse);
      await ach1.close();
      await ach2.close();

      final n1 = di<NotificationsCubit>();
      final n2 = di<NotificationsCubit>();
      expect(identical(n1, n2), isFalse);
      await n1.close();
      await n2.close();
    });
  });
}
