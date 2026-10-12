import 'package:flutter/material.dart';

/// Immutable user settings.
class Settings {
  const Settings({required this.locale, required this.themeMode});

  /// Default locale: Persian.
  static const Locale defaultLocale = Locale('fa');

  /// Default theme mode: dark.
  static const ThemeMode defaultThemeMode = ThemeMode.dark;

  final Locale locale;
  final ThemeMode themeMode;

  Settings copyWith({Locale? locale, ThemeMode? themeMode}) {
    return Settings(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Settings &&
          runtimeType == other.runtimeType &&
          locale == other.locale &&
          themeMode == other.themeMode;

  @override
  int get hashCode => Object.hash(locale, themeMode);
}
