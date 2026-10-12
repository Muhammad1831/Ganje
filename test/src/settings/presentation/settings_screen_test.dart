import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ganje/app.dart';
import 'package:ganje/src/settings/application/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpApp(WidgetTester tester, SharedPreferences prefs) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const GanjeApp(),
    ),
  );
  await tester.pumpAndSettle();
}

MaterialApp _materialApp(WidgetTester tester) =>
    tester.widget<MaterialApp>(find.byType(MaterialApp));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'switches language and theme, persists them, and restores them on restart',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      // The app starts with the defaults: Persian and the dark theme.
      await _pumpApp(tester, prefs);
      expect(_materialApp(tester).locale, const Locale('fa'));
      expect(_materialApp(tester).themeMode, ThemeMode.dark);

      // Open the settings screen.
      await tester.tap(find.byIcon(Icons.settings));
      await tester.pumpAndSettle();

      // Switch the language to English. The menu items are localized,
      // so the option is shown with its Persian name.
      await tester.tap(find.byType(DropdownButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('انگلیسی'));
      await tester.pumpAndSettle();

      // Switch the theme to light. The settings screen now shows
      // English labels after the language switch.
      await tester.tap(find.text('Light'));
      await tester.pumpAndSettle();

      // The app follows the new settings.
      expect(_materialApp(tester).locale, const Locale('en'));
      expect(_materialApp(tester).themeMode, ThemeMode.light);

      // The settings were persisted.
      expect(prefs.getString('settings/locale'), 'en');
      expect(prefs.getString('settings/themeMode'), 'light');

      // Simulate a restart: a fresh provider scope over the same storage.
      await _pumpApp(tester, prefs);
      expect(_materialApp(tester).locale, const Locale('en'));
      expect(_materialApp(tester).themeMode, ThemeMode.light);
    },
  );

  testWidgets('the home screen shows the localized greeting', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await _pumpApp(tester, prefs);

    // Persian greeting from app_fa.arb.
    expect(find.text('به گنجه خوش آمدید!'), findsOneWidget);

    // Switch to English and check the English greeting.
    await tester.tap(find.byIcon(Icons.settings));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('انگلیسی'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Ganje!'), findsOneWidget);
  });
}
