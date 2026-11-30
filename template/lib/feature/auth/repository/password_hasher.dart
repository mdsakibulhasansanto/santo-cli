import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Salted, repeated SHA-256 for passwords kept on the phone.
///
/// Good enough for a local-only login; when a real backend arrives, let the
/// server own passwords instead.
abstract final class PasswordHasher {
  static const int _saltBytes = 16;
  static const int _rounds = 10000;
  static final Random _random = Random.secure();

  static String newSalt() =>
      base64UrlEncode(List<int>.generate(_saltBytes, (_) => _random.nextInt(256)));

  static String hash(String password, String salt) {
    var digest = sha256.convert(utf8.encode('$salt:$password')).bytes;
    for (var i = 1; i < _rounds; i++) {
      digest = sha256.convert(digest).bytes;
    }
    return base64UrlEncode(digest);
  }

  /// Compares in constant time so the check does not leak how much matched.
  static bool verify(String password, String salt, String expectedHash) {
    final actual = hash(password, salt);
    if (actual.length != expectedHash.length) return false;
    var diff = 0;
    for (var i = 0; i < actual.length; i++) {
      diff |= actual.codeUnitAt(i) ^ expectedHash.codeUnitAt(i);
    }
    return diff == 0;
  }

  /// Random id for a new account.
  static String newId() =>
      List<int>.generate(_saltBytes, (_) => _random.nextInt(256))
          .map((b) => b.toRadixString(16).padLeft(2, '0'))
          .join();
}
