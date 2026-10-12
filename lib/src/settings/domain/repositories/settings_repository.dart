import '../entities/settings.dart';

/// Contract for persisting and loading user settings.
abstract class SettingsRepository {
  /// Loads the persisted settings, falling back to the app defaults
  /// (Persian locale, dark theme) when nothing was persisted yet.
  Future<Settings> load();

  /// Persists the given settings.
  Future<void> save(Settings settings);
}
