import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../preferences/app_preferences.dart';

/// Light, dark or same as the phone. Saved on the phone.
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(this._prefs) : super(_read(_prefs));

  final AppPreferences _prefs;

  static ThemeMode _read(AppPreferences prefs) {
    final saved = prefs.getString(PrefKeys.themeMode);
    return ThemeMode.values.firstWhere((m) => m.name == saved, orElse: () => ThemeMode.system);
  }

  void setMode(ThemeMode mode) {
    state = mode;
    _prefs.setString(PrefKeys.themeMode, mode.name);
  }
}

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) => ThemeModeNotifier(ref.watch(appPreferencesProvider)),
);
