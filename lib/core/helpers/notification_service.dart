import 'dart:async';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../common_ui/widgets/app_logger.dart';
import 'app_prefs.dart';

export 'firebase_token_service.dart';

class NotificationService {
  static const int _dailyNotificationId = 0;
  static const int _moodCheckNotificationId = 1;
  static const int _dailyCompletionNotificationId = 999;

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;
  StreamSubscription<String>? _tokenRefreshSub;
  StreamSubscription<RemoteMessage>? _onMessageSub;
  StreamSubscription<RemoteMessage>? _onMessageOpenedAppSub;

  Future<void> initNotifications() async {
    if (_isInitialized) return;
    final prefs = await SharedPreferences.getInstance();
    if (!(prefs.getBool('notifications_enabled') ?? true)) return;

    final settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      AppLogger.i('User denied notification permissions');
      return;
    }

    _isInitialized = true;
    AppLogger.i('User granted notification permission');
    await _subscribeToAllTopic();

    const initSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _localNotifications.initialize(initSettings);

    _onMessageSub = FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification != null) _showNotification(notification);
    });
    _onMessageOpenedAppSub = FirebaseMessaging.onMessageOpenedApp.listen((
      message,
    ) {
      final notification = message.notification;
      if (notification != null) _showNotification(notification);
    });
  }

  Future<void> _subscribeToAllTopic() async {
    if (!Platform.isIOS) {
      await _firebaseMessaging.subscribeToTopic('all');
      return;
    }
    final apnsToken = await _firebaseMessaging.getAPNSToken();
    if (apnsToken != null) {
      await _subscribeWithTimeout();
      return;
    }
    _tokenRefreshSub?.cancel();
    _tokenRefreshSub = _firebaseMessaging.onTokenRefresh.listen((_) async {
      final refreshed = await _firebaseMessaging.getAPNSToken();
      if (refreshed != null) await _subscribeWithTimeout();
    });
  }

  Future<void> _subscribeWithTimeout() async {
    await _firebaseMessaging
        .subscribeToTopic('all')
        .timeout(
          const Duration(seconds: 3),
          onTimeout: () =>
              AppLogger.w("Timeout while subscribing to topic 'all'"),
        );
  }

  Future<void> _showNotification(RemoteNotification notification) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'Achievers Channel',
        'Achievers Notifications',
        channelDescription: 'This channel is used for notifications_widgets',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    await _localNotifications.show(
      _dailyNotificationId,
      notification.title,
      notification.body,
      details,
    );
  }

  Future<void> enableNotifications() async {
    await Prefs.setData(key: 'notifications_enabled', value: true);
    await _firebaseMessaging.subscribeToTopic('all');
    AppLogger.i('Notifications enabled');
  }

  Future<void> disableNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', false);
    await _firebaseMessaging.unsubscribeFromTopic('all');
    AppLogger.i('Notifications disabled');
  }

  Future<void> checkAndRequestExactAlarmPermission() async {
    if (await Permission.scheduleExactAlarm.isDenied) {
      await Permission.scheduleExactAlarm.request();
    }
  }

  Future<void> _initializeTimeZone() async {
    tz.initializeTimeZones();
    final localTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(localTimeZone));
  }

  Future<void> scheduleDailyNotification(
    RemoteNotification notification, {
    int? hour,
    int? minutes,
  }) async {
    await checkAndRequestExactAlarmPermission();
    await _initializeTimeZone();

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_channel_id',
        'Daily Notifications',
        channelDescription: 'Daily Reminder Notifications',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    final now = tz.TZDateTime.now(tz.local);
    final scheduledTime = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour ?? 18,
      minutes ?? 0,
    );

    await _localNotifications.zonedSchedule(
      _dailyNotificationId,
      notification.title,
      notification.body,
      scheduledTime,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
    await Prefs.setData(key: 'daily_notification_enabled', value: true);
    AppLogger.i('Daily notification scheduled');
  }

  Future<void> cancelDailyNotification() async {
    await Prefs.setData(key: 'daily_notification_enabled', value: false);
    await _localNotifications.cancel(_dailyNotificationId);
    AppLogger.i('Daily notification canceled');
  }

  Future<void> showGoalReachedNotification(String title, String body) =>
      _localNotifications.show(
        _dailyNotificationId,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'goal_channel_id',
            'Goal Notifications',
            channelDescription: 'Notifications for when user reaches a goal',
            importance: Importance.max,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );

  Future<void> showDailyCompletionNotification(String title, String body) =>
      _localNotifications.show(
        _dailyCompletionNotificationId,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'daily_completion_channel_id',
            'Daily Completion Notifications',
            channelDescription:
                'Notifications for completing all daily challenges',
            importance: Importance.max,
            priority: Priority.high,
            playSound: true,
            enableVibration: true,
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
      );

  Future<void> showMoodCheckNotification(String title, String body) =>
      _localNotifications.show(
        _moodCheckNotificationId,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'mood_channel_id',
            'Mood Check Notifications',
            channelDescription:
                'Notifications to remind user to check their mood',
            importance: Importance.max,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );

  Future<void> dispose() async {
    await _tokenRefreshSub?.cancel();
    await _onMessageSub?.cancel();
    await _onMessageOpenedAppSub?.cancel();
    _tokenRefreshSub = null;
    _onMessageSub = null;
    _onMessageOpenedAppSub = null;
    _isInitialized = false;
  }
}
