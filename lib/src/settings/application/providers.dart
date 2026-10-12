import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/settings_repository_impl.dart';
import '../domain/repositories/settings_repository.dart';
import '../domain/usecases/load_settings.dart';
import '../domain/usecases/save_settings.dart';

part 'providers.g.dart';

/// SharedPreferences instance, overridden at app startup in `main.dart`.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw StateError('sharedPreferencesProvider must be overridden before use.');
}

/// [SettingsRepository] implementation backed by SharedPreferences.
@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) {
  return SharedPreferencesSettingsRepository(
    sharedPreferences: ref.watch(sharedPreferencesProvider),
  );
}

/// Use case that loads the persisted settings.
@Riverpod(keepAlive: true)
LoadSettings loadSettings(Ref ref) {
  return LoadSettings(ref.watch(settingsRepositoryProvider));
}

/// Use case that persists settings.
@Riverpod(keepAlive: true)
SaveSettings saveSettings(Ref ref) {
  return SaveSettings(ref.watch(settingsRepositoryProvider));
}
