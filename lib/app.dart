import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ganje/l10n/app_localizations.dart';

import 'src/home/presentation/home_page.dart';
import 'src/settings/application/settings_notifier.dart';
import 'src/settings/domain/entities/settings.dart';
import 'src/theme/app_theme.dart';

/// Root widget of the application.
///
/// Wires the settings provider into [MaterialApp]: the locale
/// (Persian by default, RTL is handled automatically by Flutter for
/// Persian) and the theme mode (dark by default).
class GanjeApp extends ConsumerWidget {
  const GanjeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return MaterialApp(
      title: 'Ganje',
      debugShowCheckedModeBanner: false,
      // While the settings load, fall back to the app defaults:
      // Persian locale and the dark theme.
      locale: settings.asData?.value.locale ?? Settings.defaultLocale,
      supportedLocales: const [Settings.defaultLocale, Locale('en')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: settings.asData?.value.themeMode ?? Settings.defaultThemeMode,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const HomePage(),
    );
  }
}
