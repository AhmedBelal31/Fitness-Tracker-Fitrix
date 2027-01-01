import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../dark_theme_variant.dart';
import 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  static const String themeModeKey = 'theme_mode';
  static const String darkVariantKey = 'dark_theme_variant';

  final Future<SharedPreferences> Function() _prefsProvider;

  ThemeCubit({Future<SharedPreferences> Function()? prefsProvider})
    : _prefsProvider = prefsProvider ?? SharedPreferences.getInstance,
      super(
        const ThemeState(
          appThemeMode: AppThemeMode.system,
          darkThemeVariant: DarkThemeVariant.classic,
        ),
      ) {
    _loadThemePreferences();
  }

  Future<void> _loadThemePreferences() async {
    final prefs = await _prefsProvider();
    final themeMode = _readEnum<AppThemeMode>(
      prefs,
      themeModeKey,
      AppThemeMode.values,
      AppThemeMode.system,
    );
    final darkVariant = _readEnum<DarkThemeVariant>(
      prefs,
      darkVariantKey,
      DarkThemeVariant.values,
      DarkThemeVariant.classic,
    );

    if (isClosed) return;
    emit(ThemeState(appThemeMode: themeMode, darkThemeVariant: darkVariant));
  }

  T _readEnum<T extends Enum>(
    SharedPreferences prefs,
    String key,
    List<T> values,
    T fallback,
  ) {
    final raw = prefs.get(key);
    if (raw is String) {
      // Read EnumName(e).name to bypass DarkThemeVariantExtension.name shadowing.
      return values.firstWhere(
        (e) => EnumName(e).name == raw,
        orElse: () => fallback,
      );
    }
    if (raw is int && raw >= 0 && raw < values.length) {
      return values[raw];
    }
    return fallback;
  }

  Future<void> setTheme(AppThemeMode mode) async {
    final prefs = await _prefsProvider();
    await prefs.setString(themeModeKey, EnumName(mode).name);
    if (isClosed) return;
    emit(state.copyWith(appThemeMode: mode));
  }

  Future<void> setDarkThemeVariant(DarkThemeVariant variant) async {
    final prefs = await _prefsProvider();
    await prefs.setString(darkVariantKey, EnumName(variant).name);
    if (isClosed) return;
    emit(state.copyWith(darkThemeVariant: variant));
  }
}
