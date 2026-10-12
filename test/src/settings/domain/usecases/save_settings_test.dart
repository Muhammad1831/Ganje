import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ganje/src/settings/domain/entities/settings.dart';
import 'package:ganje/src/settings/domain/repositories/settings_repository.dart';
import 'package:ganje/src/settings/domain/usecases/save_settings.dart';

class _FakeSettingsRepository implements SettingsRepository {
  _FakeSettingsRepository({required this.loadedSettings});

  final Settings loadedSettings;
  Settings? savedSettings;
  int saveCount = 0;

  @override
  Future<Settings> load() async => loadedSettings;

  @override
  Future<void> save(Settings settings) async {
    savedSettings = settings;
    saveCount++;
  }
}

void main() {
  group('SaveSettings', () {
    test('forwards the settings to the repository', () async {
      final repository = _FakeSettingsRepository(
        loadedSettings: const Settings(locale: Locale('fa'), themeMode: ThemeMode.dark),
      );
      final saveSettings = SaveSettings(repository);
      const settings = Settings(locale: Locale('en'), themeMode: ThemeMode.light);

      await saveSettings(settings);

      expect(repository.savedSettings, settings);
      expect(repository.saveCount, 1);
    });
  });
}
