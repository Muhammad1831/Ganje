import '../entities/settings.dart';
import '../repositories/settings_repository.dart';

/// Loads the persisted user settings.
class LoadSettings {
  const LoadSettings(this._repository);

  final SettingsRepository _repository;

  Future<Settings> call() => _repository.load();
}
