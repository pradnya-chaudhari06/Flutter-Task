import 'dart:io';

import 'package:contacts_manager/app/providers.dart';
import 'package:contacts_manager/app/theme/theme_mode_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ThemeModeController & FileThemePreferenceStore', () {
    test('defaults to ThemeMode.system when no preference is saved', () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'theme_pref_empty_',
      );
      addTearDown(() => tempDir.delete(recursive: true));

      final store = FileThemePreferenceStore(
        directoryProvider: () async => tempDir,
      );
      final container = ProviderContainer(
        overrides: [themePreferenceStoreProvider.overrideWithValue(store)],
      );
      addTearDown(container.dispose);

      expect(container.read(themeModeProvider), ThemeMode.system);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(container.read(themeModeProvider), ThemeMode.system);
    });

    test(
      'toggles light/dark and persists preference across container restarts',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'theme_pref_save_',
        );
        addTearDown(() => tempDir.delete(recursive: true));

        final store = FileThemePreferenceStore(
          directoryProvider: () async => tempDir,
        );

        final container1 = ProviderContainer(
          overrides: [themePreferenceStoreProvider.overrideWithValue(store)],
        );
        addTearDown(container1.dispose);

        await container1
            .read(themeModeProvider.notifier)
            .toggleLightDark(Brightness.light);
        expect(container1.read(themeModeProvider), ThemeMode.dark);

        // Simulate app restart with a fresh ProviderContainer reading same store.
        final container2 = ProviderContainer(
          overrides: [themePreferenceStoreProvider.overrideWithValue(store)],
        );
        addTearDown(container2.dispose);

        expect(container2.read(themeModeProvider), ThemeMode.system);
        await Future<void>.delayed(const Duration(milliseconds: 30));
        expect(container2.read(themeModeProvider), ThemeMode.dark);

        await container2
            .read(themeModeProvider.notifier)
            .toggleLightDark(Brightness.dark);
        expect(container2.read(themeModeProvider), ThemeMode.light);
      },
    );
  });
}
