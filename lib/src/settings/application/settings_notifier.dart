import 'package:flutter/material.dart';
import 'package:ganje/src/settings/domain/entities/settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


import 'providers.dart';
part 'settings_notifier.g.dart';

/// Holds the user settings (locale + theme mode).
///
/// Loads the persisted settings on startup, defaulting to Persian (fa)
/// and the dark theme. Every change is persisted via [SaveSettings].
@Riverpod(keepAlive: true)
class SettingsNotifier extends _$SettingsNotifier {
  @override
  Future<Settings> build() async {
    return await ref.read(loadSettingsProvider)();
  }

  /// Changes the app locale and persists the new settings.
  Future<void> setLocale(Locale locale) async {
    final current = state.value;
    if (current == null) return;
    await _update(current.copyWith(locale: locale));
  }

  /// Changes the app theme mode and persists the new settings.
  Future<void> setThemeMode(ThemeMode themeMode) async {
    final current = state.value;
    if (current == null) return;
    await _update(current.copyWith(themeMode: themeMode));
  }

  Future<void> _update(Settings settings) async {
    final previous = state;
    // Optimistic update so the UI reacts instantly.
    state = AsyncValue.data(settings);
    try {
      await ref.read(saveSettingsProvider)(settings);
    } on Object {
      // Revert to the previous settings if persistence fails.
      state = previous;
    }
  }
}
