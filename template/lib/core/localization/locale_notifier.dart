import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../constants/app_config.dart';
import '../preferences/app_preferences.dart';

/// Holds the current app language (English / Bangla) and saves it on the phone.
class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier(this._prefs)
    : super(Locale(_prefs.getString(PrefKeys.locale) ?? AppConfig.defaultLocale));

  final AppPreferences _prefs;

  void setLocale(Locale locale) {
    state = locale;
    _prefs.setString(PrefKeys.locale, locale.languageCode);
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>(
  (ref) => LocaleNotifier(ref.watch(appPreferencesProvider)),
);
