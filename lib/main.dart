import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/common_ui/widgets/app_logger.dart';
import 'core/di/get_it.dart';
import 'core/helpers/app_prefs.dart';
import 'core/helpers/bloc_observer.dart';
import 'core/helpers/notification_service.dart';
import 'core/networking/token_manager.dart';
import 'core/routing/app_router.dart';
import 'core/services/hive_service.dart';
import 'core/services/sound_service.dart';
import 'firebase_options.dart';
import 'fitrix_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Bloc.observer = MyBlocObserver();
  await setupServiceLocator();
  await ScreenUtil.ensureScreenSize();
  await Prefs.init();
  await _initNonCriticalServices();

  await TokenManager.instance.init();
  await HiveService().init();

  runApp(
    DevicePreview(
      enabled: false,
      builder: (_) => FitrixApp(appRouter: AppRouter()),
    ),
  );
}

Future<void> _initNonCriticalServices() async {
  try {
    await di<NotificationService>().initNotifications().timeout(
      const Duration(seconds: 3),
    );
  } catch (e, stack) {
    AppLogger.w(
      'Notification init failed or timed out',
      error: e,
      stackTrace: stack,
    );
  }

  try {
    await di<FirebaseTokenService>().handleToken();
  } catch (e, stack) {
    AppLogger.w('FCM token sync skipped', error: e, stackTrace: stack);
  }

  try {
    await SoundService.instance.init();
  } catch (e, stack) {
    AppLogger.w('SoundService init skipped', error: e, stackTrace: stack);
  }
}
