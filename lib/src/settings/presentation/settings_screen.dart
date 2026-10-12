import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ganje/l10n/app_localizations.dart';

import '../application/settings_notifier.dart';

/// Screen where the user can switch the app language and theme.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: settings.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text('$error')),
        data: (settings) => ListView(
          children: [
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(l10n.languageLabel),
              subtitle: Text(_languageName(l10n, settings.locale)),
              trailing: DropdownButton<String>(
                value: settings.locale.languageCode,
                items: [
                  DropdownMenuItem(
                    value: 'fa',
                    child: Text(l10n.languagePersian),
                  ),
                  DropdownMenuItem(
                    value: 'en',
                    child: Text(l10n.languageEnglish),
                  ),
                ],
                onChanged: (languageCode) {
                  if (languageCode != null) {
                    ref
                        .read(settingsProvider.notifier)
                        .setLocale(Locale(languageCode));
                  }
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.palette),
              title: Text(l10n.themeLabel),
              subtitle: Text(_themeName(l10n, settings.themeMode)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SegmentedButton<ThemeMode>(
                segments: [
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text(l10n.themeLight),
                    icon: const Icon(Icons.light_mode),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text(l10n.themeDark),
                    icon: const Icon(Icons.dark_mode),
                  ),
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text(l10n.themeSystem),
                    icon: const Icon(Icons.settings_brightness),
                  ),
                ],
                selected: {settings.themeMode},
                onSelectionChanged: (themeModes) {
                  ref
                      .read(settingsProvider.notifier)
                      .setThemeMode(themeModes.first);
                },
              ),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: Text(l10n.greeting),
            ),
          ],
        ),
      ),
    );
  }

  String _languageName(AppLocalizations l10n, Locale locale) {
    return locale.languageCode == 'en'
        ? l10n.languageEnglish
        : l10n.languagePersian;
  }

  String _themeName(AppLocalizations l10n, ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return l10n.themeLight;
      case ThemeMode.dark:
        return l10n.themeDark;
      case ThemeMode.system:
        return l10n.themeSystem;
    }
  }
}
