// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the user settings (locale + theme mode).
///
/// Loads the persisted settings on startup, defaulting to Persian (fa)
/// and the dark theme. Every change is persisted via [SaveSettings].

@ProviderFor(SettingsNotifier)
final settingsProvider = SettingsNotifierProvider._();

/// Holds the user settings (locale + theme mode).
///
/// Loads the persisted settings on startup, defaulting to Persian (fa)
/// and the dark theme. Every change is persisted via [SaveSettings].
final class SettingsNotifierProvider
    extends $AsyncNotifierProvider<SettingsNotifier, Settings> {
  /// Holds the user settings (locale + theme mode).
  ///
  /// Loads the persisted settings on startup, defaulting to Persian (fa)
  /// and the dark theme. Every change is persisted via [SaveSettings].
  SettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsNotifierHash();

  @$internal
  @override
  SettingsNotifier create() => SettingsNotifier();
}

String _$settingsNotifierHash() => r'd695efbf947cb5d46bf7a921d238008d459dbbc1';

/// Holds the user settings (locale + theme mode).
///
/// Loads the persisted settings on startup, defaulting to Persian (fa)
/// and the dark theme. Every change is persisted via [SaveSettings].

abstract class _$SettingsNotifier extends $AsyncNotifier<Settings> {
  FutureOr<Settings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Settings>, Settings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Settings>, Settings>,
              AsyncValue<Settings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
