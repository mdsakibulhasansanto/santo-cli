import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive_ce.dart';

import '../../../core/utils/validators.dart';
import '../model/auth_failure.dart';
import '../model/user_model.dart';
import 'password_hasher.dart';

/// Local login: accounts and the signed-in session live in one Hive box on
/// the phone. No server, no database.
///
/// Box layout:
/// - `user:<stored phone>` → [UserModel.toJson]
/// - `session` → `{user_id: ...}` while someone is signed in
///
/// Without a box (tests) it keeps everything in memory.
class AuthRepository {
  AuthRepository(this._box);

  static const String boxName = 'auth';
  static const String _userPrefix = 'user:';
  static const String _session = 'session';
  static const String _userId = 'user_id';

  /// Opens the box. Call once in `main.dart`, after `HiveService.init`.
  static Future<Box<Map>> openBox() => Hive.openBox<Map>(boxName);

  final Box<Map>? _box;
  final Map<String, Map> _memory = {};

  Map? _read(String key) => _box == null ? _memory[key] : _box.get(key);

  Future<void> _write(String key, Map value) async {
    final box = _box;
    box == null ? _memory[key] = value : await box.put(key, value);
  }

  Future<void> _delete(String key) async {
    final box = _box;
    box == null ? _memory.remove(key) : await box.delete(key);
  }

  UserModel? _userByPhone(String storedPhone) {
    final json = _read('$_userPrefix$storedPhone');
    return json == null ? null : UserModel.fromJson(Map<String, dynamic>.from(json));
  }

  Iterable<UserModel> get _allUsers {
    final entries = _box == null
        ? _memory.entries
        : _box.toMap().entries.map((e) => MapEntry(e.key.toString(), e.value));
    return entries
        .where((e) => e.key.startsWith(_userPrefix))
        .map((e) => UserModel.fromJson(Map<String, dynamic>.from(e.value)));
  }

  /// The signed-in user, or null. Read at app start to stay logged in.
  UserModel? currentUser() {
    final id = _read(_session)?[_userId] as String?;
    if (id == null) return null;
    for (final user in _allUsers) {
      if (user.id == id) return user;
    }
    return null;
  }

  /// Creates an account and signs it in. [phone] as typed: `01XXXXXXXXX`.
  Future<UserModel> signUp({
    required String name,
    required String phone,
    required String password,
  }) async {
    final storedPhone = Validators.toStoredPhone(phone);
    if (_userByPhone(storedPhone) != null) {
      throw const AuthException(AuthFailure.phoneTaken);
    }
    final salt = PasswordHasher.newSalt();
    final user = UserModel(
      id: PasswordHasher.newId(),
      name: name.trim(),
      phone: storedPhone,
      passwordHash: PasswordHasher.hash(password, salt),
      salt: salt,
      createdAt: DateTime.now(),
    );
    await _write('$_userPrefix$storedPhone', user.toJson());
    await _startSession(user);
    return user;
  }

  Future<UserModel> signIn({required String phone, required String password}) async {
    final user = _userByPhone(Validators.toStoredPhone(phone));
    if (user == null || !PasswordHasher.verify(password, user.salt, user.passwordHash)) {
      throw const AuthException(AuthFailure.invalidCredentials);
    }
    await _startSession(user);
    return user;
  }

  Future<void> signOut() => _delete(_session);

  Future<void> _startSession(UserModel user) => _write(_session, {_userId: user.id});
}

/// Replaced in `main.dart` with the opened box.
final authBoxProvider = Provider<Box<Map>?>((ref) => null);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(authBoxProvider)),
);
