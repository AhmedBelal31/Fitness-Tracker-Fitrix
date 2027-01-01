import '../../../features/notifications/data/repositories/notifications_repository_impl.dart';
import '../../../features/notifications/domain/repository.dart';
import '../../../features/notifications/presentation/cubit/notifications_cubit.dart';
import '../get_it.dart';

void setupNotificationsModule() {
  di.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepositoryImpl(apiService: di()),
  );

  di.registerLazySingleton(() => NotificationsCubit(repository: di()));
}
