import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/entities/settings.dart';
import '../domain/repositories/settings_repository.dart';

/// [SharedPreferences]-based implementation of [SettingsRepository].
class SharedPreferencesSettingsRepository implements SettingsRepository {
  SharedPreferencesSettingsRepository({required this._sharedPreferences});

  final SharedPreferences _sharedPreferences;

  static const _localeKey = 'settings/locale';
  static const _themeModeKey = 'settings/themeMode';

  @override
  Future<Settings> load() async {
    final languageCode = _sharedPreferences.getString(_localeKey);
    final themeModeName = _sharedPreferences.getString(_themeModeKey);
    return Settings(
      locale: _localeFrom(languageCode),
      themeMode: _themeModeFrom(themeModeName),
    );
  }

  @override
  Future<void> save(Settings settings) async {
    await _sharedPreferences.setString(
      _localeKey,
      settings.locale.languageCode,
    );
    await _sharedPreferences.setString(_themeModeKey, settings.themeMode.name);
  }

  Locale _localeFrom(String? languageCode) {
    if (languageCode == 'en') return const Locale('en');
    return Settings.defaultLocale;
  }

  ThemeMode _themeModeFrom(String? name) {
    switch (name) {
      case 'light':
        return ThemeMode.light;
      case 'system':
        return ThemeMode.system;
      case 'dark':
        return ThemeMode.dark;
      default:
        return Settings.defaultThemeMode;
    }
  }
}
