import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/auth_failure.dart';
import '../model/user_model.dart';
import '../repository/auth_repository.dart';

@immutable
class AuthState {
  const AuthState({this.user, this.isLoading = false, this.failure});

  final UserModel? user;
  final bool isLoading;

  /// Last error, cleared on the next attempt.
  final AuthFailure? failure;

  bool get isSignedIn => user != null;
}

/// Holds who is signed in. Screens call [signIn], [signUp] and [signOut];
/// the router listens to [AuthState.isSignedIn] and moves between screens.
class AuthNotifier extends Notifier<AuthState> {
  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  AuthState build() => AuthState(user: ref.watch(authRepositoryProvider).currentUser());

  Future<bool> signIn({required String phone, required String password}) =>
      _run(() => _repo.signIn(phone: phone, password: password));

  Future<bool> signUp({
    required String name,
    required String phone,
    required String password,
  }) => _run(() => _repo.signUp(name: name, phone: phone, password: password));

  Future<void> signOut() async {
    await _repo.signOut();
    state = const AuthState();
  }

  /// Clears the last error, e.g. when the user starts typing again.
  void clearFailure() {
    if (state.failure != null) state = AuthState(user: state.user);
  }

  Future<bool> _run(Future<UserModel> Function() action) async {
    state = AuthState(user: state.user, isLoading: true);
    try {
      state = AuthState(user: await action());
      return true;
    } on AuthException catch (e) {
      state = AuthState(user: state.user, failure: e.failure);
      return false;
    }
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
