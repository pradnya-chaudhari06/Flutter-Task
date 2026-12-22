import 'dart:async';
import 'dart:io';

import 'package:contacts_manager/app/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Persistence contract for storing the user's [ThemeMode] preference locally.
abstract interface class ThemePreferenceStore {
  Future<ThemeMode?> loadThemeMode();
  Future<void> saveThemeMode(ThemeMode mode);
}

/// File-backed [ThemePreferenceStore] using `path_provider` application support
/// storage so theme preferences survive restarts without altering the SQLite
/// schema or adding dependencies.
class FileThemePreferenceStore implements ThemePreferenceStore {
  FileThemePreferenceStore({Future<Directory> Function()? directoryProvider})
    : _directoryProvider = directoryProvider ?? getApplicationSupportDirectory;

  static const String _fileName = 'theme_mode.txt';
  final Future<Directory> Function() _directoryProvider;

  Future<File> _resolveFile() async {
    final dir = await _directoryProvider();
    return File(p.join(dir.path, _fileName));
  }

  @override
  Future<ThemeMode?> loadThemeMode() async {
    try {
      final file = await _resolveFile();
      if (!await file.exists()) {
        return null;
      }
      final raw = (await file.readAsString()).trim();
      return switch (raw) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        'system' => ThemeMode.system,
        _ => null,
      };
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    try {
      final file = await _resolveFile();
      await file.parent.create(recursive: true);
      await file.writeAsString(mode.name, flush: true);
    } catch (_) {
      // Non-fatal: failing to persist theme preference must never break UI.
    }
  }
}

/// Riverpod [Notifier] managing reactive [ThemeMode] state and local
/// persistence. Defaults to [ThemeMode.system] when no preference is saved.
class ThemeModeController extends Notifier<ThemeMode> {
  late ThemePreferenceStore _store;
  bool _hasUserOverride = false;

  @override
  ThemeMode build() {
    _store = ref.watch(themePreferenceStoreProvider);
    _hasUserOverride = false;
    unawaited(_hydrate());
    return ThemeMode.system;
  }

  Future<void> _hydrate() async {
    final saved = await _store.loadThemeMode();
    if (!ref.mounted || _hasUserOverride || saved == null) {
      return;
    }
    state = saved;
  }

  /// Sets [mode] immediately and persists it asynchronously.
  Future<void> setThemeMode(ThemeMode mode) async {
    _hasUserOverride = true;
    state = mode;
    await _store.saveThemeMode(mode);
  }

  /// Toggles between light and dark mode based on [effectiveBrightness] when
  /// currently following [ThemeMode.system].
  Future<void> toggleLightDark(Brightness effectiveBrightness) {
    final nextMode = switch (state) {
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.light,
      ThemeMode.system =>
        effectiveBrightness == Brightness.dark
            ? ThemeMode.light
            : ThemeMode.dark,
    };
    return setThemeMode(nextMode);
  }
}
