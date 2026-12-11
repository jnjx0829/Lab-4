import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  static Future<bool> loadThemeMode() async {
    return await _storage.read(key: _key) != 'light';
  }

  static Future<void> saveThemeMode(bool isDarkMode) {
    return _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
  }
}
