// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// SharedPreferences instance, overridden at app startup in `main.dart`.

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// SharedPreferences instance, overridden at app startup in `main.dart`.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// SharedPreferences instance, overridden at app startup in `main.dart`.
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'06213d87927a06e07811fd3234137866663d45fe';

/// [SettingsRepository] implementation backed by SharedPreferences.

@ProviderFor(settingsRepository)
final settingsRepositoryProvider = SettingsRepositoryProvider._();

/// [SettingsRepository] implementation backed by SharedPreferences.

final class SettingsRepositoryProvider
    extends
        $FunctionalProvider<
          SettingsRepository,
          SettingsRepository,
          SettingsRepository
        >
    with $Provider<SettingsRepository> {
  /// [SettingsRepository] implementation backed by SharedPreferences.
  SettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<SettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettingsRepository create(Ref ref) {
    return settingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettingsRepository>(value),
    );
  }
}

String _$settingsRepositoryHash() =>
    r'1a005d3fd57177f72e7e7714fd60e402c33a5ea2';

/// Use case that loads the persisted settings.

@ProviderFor(loadSettings)
final loadSettingsProvider = LoadSettingsProvider._();

/// Use case that loads the persisted settings.

final class LoadSettingsProvider
    extends $FunctionalProvider<LoadSettings, LoadSettings, LoadSettings>
    with $Provider<LoadSettings> {
  /// Use case that loads the persisted settings.
  LoadSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loadSettingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loadSettingsHash();

  @$internal
  @override
  $ProviderElement<LoadSettings> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LoadSettings create(Ref ref) {
    return loadSettings(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoadSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoadSettings>(value),
    );
  }
}

String _$loadSettingsHash() => r'0fb6fbdae549b18cb6321f1a0ddbda9c442dc3db';

/// Use case that persists settings.

@ProviderFor(saveSettings)
final saveSettingsProvider = SaveSettingsProvider._();

/// Use case that persists settings.

final class SaveSettingsProvider
    extends $FunctionalProvider<SaveSettings, SaveSettings, SaveSettings>
    with $Provider<SaveSettings> {
  /// Use case that persists settings.
  SaveSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveSettingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveSettingsHash();

  @$internal
  @override
  $ProviderElement<SaveSettings> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SaveSettings create(Ref ref) {
    return saveSettings(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveSettings>(value),
    );
  }
}

String _$saveSettingsHash() => r'6570330c7cf671a356baa4a42194acfede8b6dc8';
