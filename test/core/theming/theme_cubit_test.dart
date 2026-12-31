import 'dart:async';

import 'package:fitrix/core/theming/cubit/theme_cubit.dart';
import 'package:fitrix/core/theming/cubit/theme_state.dart';
import 'package:fitrix/core/theming/dark_theme_variant.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ThemeCubit', () {
    test('loads defaults when preferences are empty', () async {
      SharedPreferences.setMockInitialValues({});
      final cubit = ThemeCubit();
      addTearDown(cubit.close);

      await pumpEventQueue();

      expect(cubit.state.appThemeMode, AppThemeMode.system);
      expect(cubit.state.darkThemeVariant, DarkThemeVariant.classic);
    });

    test('persists and loads theme mode and dark variant by name', () async {
      SharedPreferences.setMockInitialValues({});
      final cubit = ThemeCubit();
      addTearDown(cubit.close);

      await cubit.setTheme(AppThemeMode.dark);
      await cubit.setDarkThemeVariant(DarkThemeVariant.amoled);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(ThemeCubit.themeModeKey), 'dark');
      expect(prefs.getString(ThemeCubit.darkVariantKey), 'amoled');

      final reloaded = ThemeCubit();
      addTearDown(reloaded.close);
      await pumpEventQueue();

      expect(reloaded.state.appThemeMode, AppThemeMode.dark);
      expect(reloaded.state.darkThemeVariant, DarkThemeVariant.amoled);
    });

    test('migrates safely from legacy int indices', () async {
      SharedPreferences.setMockInitialValues({
        ThemeCubit.themeModeKey: 1,
        ThemeCubit.darkVariantKey: 3,
      });
      final cubit = ThemeCubit();
      addTearDown(cubit.close);

      await pumpEventQueue();

      expect(cubit.state.appThemeMode, AppThemeMode.dark);
      expect(cubit.state.darkThemeVariant, DarkThemeVariant.sunset);
    });

    test(
      'falls back safely on invalid or out-of-range stored values',
      () async {
        SharedPreferences.setMockInitialValues({
          ThemeCubit.themeModeKey: 'corrupted_mode',
          ThemeCubit.darkVariantKey: 99,
        });
        final cubit = ThemeCubit();
        addTearDown(cubit.close);

        await pumpEventQueue();

        expect(cubit.state.appThemeMode, AppThemeMode.system);
        expect(cubit.state.darkThemeVariant, DarkThemeVariant.classic);
      },
    );

    test('does not emit after close when preferences resolve late', () async {
      SharedPreferences.setMockInitialValues({'theme_mode': 'light'});
      final prefsCompleter = Completer<SharedPreferences>();
      final cubit = ThemeCubit(prefsProvider: () => prefsCompleter.future);

      await cubit.close();
      prefsCompleter.complete(await SharedPreferences.getInstance());
      await pumpEventQueue();

      expect(cubit.isClosed, isTrue);
    });
  });
}
