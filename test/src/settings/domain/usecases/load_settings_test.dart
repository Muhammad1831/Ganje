import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ganje/src/settings/domain/entities/settings.dart';
import 'package:ganje/src/settings/domain/repositories/settings_repository.dart';
import 'package:ganje/src/settings/domain/usecases/load_settings.dart';

class _FakeSettingsRepository implements SettingsRepository {
  _FakeSettingsRepository({required this.loadedSettings});

  final Settings loadedSettings;

  @override
  Future<Settings> load() async => loadedSettings;

  @override
  Future<void> save(Settings settings) async {}
}

void main() {
  group('LoadSettings', () {
    test('returns the settings loaded by the repository', () async {
      const settings = Settings(locale: Locale('en'), themeMode: ThemeMode.light);
      final repository = _FakeSettingsRepository(loadedSettings: settings);
      final loadSettings = LoadSettings(repository);

      expect(await loadSettings(), settings);
    });

    test('returns the app defaults when nothing is persisted', () async {
      const settings = Settings(
        locale: Settings.defaultLocale,
        themeMode: Settings.defaultThemeMode,
      );
      final repository = _FakeSettingsRepository(loadedSettings: settings);
      final loadSettings = LoadSettings(repository);

      expect(
        await loadSettings(),
        const Settings(locale: Locale('fa'), themeMode: ThemeMode.dark),
      );
    });
  });
}
