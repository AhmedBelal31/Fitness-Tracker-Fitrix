import 'package:equatable/equatable.dart';
import '../dark_theme_variant.dart';

enum AppThemeMode { light, dark, system }

class ThemeState extends Equatable {
  final AppThemeMode appThemeMode;
  final DarkThemeVariant darkThemeVariant;

  const ThemeState({
    required this.appThemeMode,
    this.darkThemeVariant = DarkThemeVariant.classic,
  });

  ThemeState copyWith({
    AppThemeMode? appThemeMode,
    DarkThemeVariant? darkThemeVariant,
  }) {
    return ThemeState(
      appThemeMode: appThemeMode ?? this.appThemeMode,
      darkThemeVariant: darkThemeVariant ?? this.darkThemeVariant,
    );
  }

  @override
  List<Object?> get props => [appThemeMode, darkThemeVariant];
}
