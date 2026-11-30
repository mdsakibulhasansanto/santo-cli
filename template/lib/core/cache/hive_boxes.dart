/// Hive box names. Open each one in [HiveService.init].
abstract final class HiveBoxes {
  /// Small settings: theme, language, device id.
  static const String settings = 'settings';

  /// API / database responses kept for offline and fast start.
  static const String cache = 'cache';
}
