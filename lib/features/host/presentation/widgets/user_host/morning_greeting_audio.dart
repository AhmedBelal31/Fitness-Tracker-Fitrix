import 'package:fitrix/core/common_ui/widgets/app_logger.dart';
import 'package:fitrix/core/services/sound_service.dart';
import 'package:ntp/ntp.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _lastGreetingKey = 'last_greeting_date';

Future<void> playMorningGreetingAudio() async {
  try {
    DateTime now;
    try {
      now = await NTP.now();
      AppLogger.d('Using NTP time: $now');
    } catch (_) {
      now = DateTime.now();
      AppLogger.d('NTP failed, using device time: $now');
    }

    if (now.hour >= 12) return;

    final prefs = await SharedPreferences.getInstance();
    final lastGreetingDate = prefs.getString(_lastGreetingKey);
    final todayDate = '${now.year}-${now.month}-${now.day}';
    if (lastGreetingDate == todayDate) return;

    await SoundService.instance.playSound(
      'assets/sounds/good_morning.mp3',
      volume: 0.8,
    );
    await prefs.setString(_lastGreetingKey, todayDate);
  } catch (e) {
    AppLogger.e('Error playing morning audio', error: e);
  }
}
