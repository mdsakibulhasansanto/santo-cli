import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive_ce.dart';

import 'hive_service.dart';

/// Keys for cached data. Do not type a cache key anywhere else.
abstract final class CacheKeys {
  static const String profile = 'profile';
}

/// JSON cache on Hive with an optional expiry.
///
/// ```dart
/// final cache = ref.read(cacheStoreProvider);
/// await cache.put(CacheKeys.profile, profile.toJson(), ttl: const Duration(hours: 1));
/// final json = cache.get(CacheKeys.profile); // null when missing or expired
/// ```
/// Without a box (tests) it just keeps nothing.
class CacheStore {
  const CacheStore(this._box);

  final Box<Map>? _box;

  static const String _data = 'data';
  static const String _expiresAt = 'expiresAt';

  /// Saves [value] (anything JSON-like: Map, List, String, num, bool).
  Future<void> put(String key, Object? value, {Duration? ttl}) async {
    await _box?.put(key, {
      _data: value,
      _expiresAt: ttl == null ? null : DateTime.now().add(ttl).millisecondsSinceEpoch,
    });
  }

  /// The saved value, or null when there is none or it has expired.
  T? get<T>(String key) {
    final entry = _box?.get(key);
    if (entry == null) return null;
    final expiresAt = entry[_expiresAt] as int?;
    if (expiresAt != null && DateTime.now().millisecondsSinceEpoch > expiresAt) {
      _box?.delete(key);
      return null;
    }
    return entry[_data] as T?;
  }

  /// A saved JSON object as `Map<String, dynamic>` (Hive gives back plain Maps).
  Map<String, dynamic>? getJson(String key) {
    final value = get<Map>(key);
    return value == null ? null : Map<String, dynamic>.from(value);
  }

  bool has(String key) => get<Object>(key) != null;

  Future<void> remove(String key) async => _box?.delete(key);

  /// Clears all cached data (e.g. on logout).
  Future<void> clear() async => _box?.clear();
}

/// Replaced in `main.dart` with the opened box.
final cacheStoreProvider = Provider<CacheStore>((ref) => const CacheStore(null));

/// Helper so `main.dart` can build the real store.
CacheStore openCacheStore() => CacheStore(HiveService.cache);
