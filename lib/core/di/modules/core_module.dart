import '../../helpers/notification_service.dart';
import '../../networking/dio_helper.dart';
import '../../networking/token_manager.dart';
import '../../services/hive_service.dart';
import '../../services/signalr_service.dart';
import '../../services/sound_service.dart';
import '../get_it.dart';

void setupCoreModule() {
  di.registerLazySingleton<TokenManager>(() => TokenManager.instance);
  di.registerLazySingleton<HiveService>(() => HiveService());
  di.registerLazySingleton<SignalRService>(() => SignalRService.instance);
  di.registerLazySingleton<ApiService>(
    () => ApiService(tokenManager: di<TokenManager>()),
  );
  di.registerLazySingleton<NotificationService>(() => NotificationService());
  di.registerLazySingleton<SoundService>(() => SoundService.instance);
  di.registerLazySingleton<FirebaseTokenService>(() => FirebaseTokenService());
}
