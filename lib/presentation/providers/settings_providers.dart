import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import 'storage_providers.dart';

final forceErrorProvider =
    NotifierProvider<ForceErrorNotifier, bool>(ForceErrorNotifier.new);

class ForceErrorNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setEnabled(bool value) {
    state = value;
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final stored = ref.watch(sharedPreferencesProvider).getString(
          AppConstants.themeModeStorageKey,
        );
    return switch (stored) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    await ref.read(sharedPreferencesProvider).setString(
          AppConstants.themeModeStorageKey,
          mode.name,
        );
  }

  Future<void> toggleDark(bool isDark) {
    return setMode(isDark ? ThemeMode.dark : ThemeMode.light);
  }
}
