import '../entities/settings.dart';
import '../repositories/settings_repository.dart';

/// Persists the given user settings.
class SaveSettings {
  const SaveSettings(this._repository);

  final SettingsRepository _repository;

  Future<void> call(Settings settings) => _repository.save(settings);
}
