import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  static const _key = 'app_theme_mode';
  static const _storage = FlutterSecureStorage();

  static Future<ThemeMode> loadThemeMode() async {
    try {
      final value = await _storage.read(key: _key);
      return value == 'light' ? ThemeMode.light : ThemeMode.dark;
    } catch (_) {
      return ThemeMode.dark;
    }
  }

  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
    } catch (_) {}
  }
}
