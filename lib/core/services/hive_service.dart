import 'package:hive_flutter/hive_flutter.dart';
import '../../features/auth/data/models/login_profile_model.dart';
import '../common_ui/widgets/app_logger.dart';

class HiveService {
  static final HiveService _instance = HiveService._internal();
  factory HiveService() => _instance;
  HiveService._internal();

  static const String _profileBox = 'profileBox';
  static const String _profileKey = 'userProfile';

  Future<void> init() async {
    await Hive.initFlutter();

    final adapter = LoginProfileModelAdapter();
    if (!Hive.isAdapterRegistered(adapter.typeId)) {
      Hive.registerAdapter(adapter);
    }

    await _openProfileBoxSafely();
    AppLogger.i('HiveService initialized');
  }

  Future<void> _openProfileBoxSafely() async {
    if (Hive.isBoxOpen(_profileBox)) return;
    try {
      await Hive.openBox<LoginProfileModel>(_profileBox);
    } catch (e, stack) {
      AppLogger.w(
        'Hive profile box corrupted; recreating',
        error: e,
        stackTrace: stack,
      );
      await Hive.deleteBoxFromDisk(_profileBox);
      await Hive.openBox<LoginProfileModel>(_profileBox);
    }
  }

  Future<void> saveProfile(LoginProfileModel profile) async {
    final box = Hive.box<LoginProfileModel>(_profileBox);
    await box.put(_profileKey, profile);
    AppLogger.d('Hive profile saved');
  }

  LoginProfileModel? getProfile() {
    final box = Hive.box<LoginProfileModel>(_profileBox);
    return box.get(_profileKey);
  }

  Future<void> clearProfile() async {
    final box = Hive.box<LoginProfileModel>(_profileBox);
    await box.delete(_profileKey);
    AppLogger.d('Hive profile cleared');
  }

  Future<void> clearAll() async {
    if (Hive.isBoxOpen(_profileBox)) {
      await Hive.box<LoginProfileModel>(_profileBox).clear();
    }
    await Hive.deleteBoxFromDisk(_profileBox);
    AppLogger.d('All Hive data cleared');
  }
}
