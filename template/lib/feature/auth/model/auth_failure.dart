/// Why a sign in / sign up did not work. Screens turn these into text.
enum AuthFailure {
  /// Sign up: an account with this phone already exists on the phone.
  phoneTaken,

  /// Sign in: no account with this phone, or the password is wrong.
  /// One message for both, so nobody can find out which phones exist.
  invalidCredentials,
}

class AuthException implements Exception {
  const AuthException(this.failure);

  final AuthFailure failure;

  @override
  String toString() => 'AuthException(${failure.name})';
}
