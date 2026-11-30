import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive_ce.dart';

import '../cache/hive_service.dart';

/// Keys for settings saved on the phone.
abstract final class PrefKeys {
  static const String themeMode = 'theme_mode';
  static const String locale = 'locale';

  /// Random id for this install, used for the push token row.
  static const String deviceId = 'device_id';
}

/// Small settings saved on the phone (theme, language), stored in Hive.
/// Without a box (tests) it just keeps nothing.
class AppPreferences {
  const AppPreferences(this._box);

  /// Uses the settings box opened by [HiveService.init].
  factory AppPreferences.load() => AppPreferences(HiveService.settings);

  final Box<String>? _box;

  String? getString(String key) => _box?.get(key);

  Future<void> setString(String key, String value) async {
    await _box?.put(key, value);
  }

  Future<void> remove(String key) async {
    await _box?.delete(key);
  }
}

/// Replaced in `main.dart` with the loaded preferences.
final appPreferencesProvider = Provider<AppPreferences>((ref) => const AppPreferences(null));
