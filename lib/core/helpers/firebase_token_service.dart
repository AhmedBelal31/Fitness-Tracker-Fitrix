import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../common_ui/widgets/app_logger.dart';

class FirebaseTokenService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<String?> handleToken() async {
    try {
      final token = await _firebaseMessaging.getToken();
      if (token != null) {
        AppLogger.d('FCM token retrieved');
        return token;
      }
      AppLogger.w('Failed to retrieve FCM token');
    } catch (e, stack) {
      AppLogger.w('Error retrieving FCM token', error: e, stackTrace: stack);
    }
    return null;
  }

  Future<bool> isNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('notifications_enabled') ?? true;
  }
}
