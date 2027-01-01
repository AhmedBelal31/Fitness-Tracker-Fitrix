import 'package:fitrix/features/profile/presentation/cubits/localization/locale_cubit/locale_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LocaleCubit', () {
    test('loads saved locale and toggles between en and ar', () async {
      SharedPreferences.setMockInitialValues({'app_locale': 'en'});
      final cubit = LocaleCubit();
      addTearDown(cubit.close);
      await pumpEventQueue();

      expect(cubit.state.locale.languageCode, 'en');

      cubit.toggleLanguage();
      await pumpEventQueue();
      expect(cubit.state.locale.languageCode, 'ar');

      cubit.toggleLanguage();
      await pumpEventQueue();
      expect(cubit.state.locale.languageCode, 'en');
    });
  });
}
