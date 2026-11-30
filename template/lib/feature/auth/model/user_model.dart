import 'package:flutter/foundation.dart';

/// A user account saved on this phone (Hive). [passwordHash] and [salt]
/// never leave the device and are never shown in the UI.
@immutable
class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.passwordHash,
    required this.salt,
    required this.createdAt,
  });

  final String id;
  final String name;

  /// Stored form, e.g. `8801712345678` (see `Validators.toStoredPhone`).
  final String phone;
  final String passwordHash;
  final String salt;
  final DateTime createdAt;

  static const String _id = 'id';
  static const String _name = 'name';
  static const String _phone = 'phone';
  static const String _passwordHash = 'password_hash';
  static const String _salt = 'salt';
  static const String _createdAt = 'created_at';

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json[_id] as String,
    name: json[_name] as String,
    phone: json[_phone] as String,
    passwordHash: json[_passwordHash] as String,
    salt: json[_salt] as String,
    createdAt: DateTime.fromMillisecondsSinceEpoch(json[_createdAt] as int),
  );

  Map<String, dynamic> toJson() => {
    _id: id,
    _name: name,
    _phone: phone,
    _passwordHash: passwordHash,
    _salt: salt,
    _createdAt: createdAt.millisecondsSinceEpoch,
  };

  @override
  bool operator ==(Object other) => other is UserModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
