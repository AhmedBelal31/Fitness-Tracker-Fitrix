import 'package:fitrix/core/theming/cubit/theme_state.dart';
import 'package:fitrix/fitrix_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('resolveThemeMode', () {
    test('maps all AppThemeMode values to Flutter ThemeMode', () {
      expect(resolveThemeMode(AppThemeMode.light), ThemeMode.light);
      expect(resolveThemeMode(AppThemeMode.dark), ThemeMode.dark);
      expect(resolveThemeMode(AppThemeMode.system), ThemeMode.system);
    });
  });
}
