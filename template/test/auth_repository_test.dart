import 'dart:io';

import 'package:amarbazar_customer_app/feature/auth/model/auth_failure.dart';
import 'package:amarbazar_customer_app/feature/auth/repository/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive_ce.dart';

void main() {
  late Directory dir;
  late AuthRepository repo;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('auth_test');
    Hive.init(dir.path);
    repo = AuthRepository(await AuthRepository.openBox());
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  test('sign up saves the user and signs them in', () async {
    final user = await repo.signUp(name: ' Rahim ', phone: '01712345678', password: 'secret1');
    expect(user.name, 'Rahim');
    expect(user.phone, '8801712345678');
    expect(user.passwordHash, isNot(contains('secret1')));
    expect(repo.currentUser(), user);
  });

  test('session survives reopening the box (app restart)', () async {
    await repo.signUp(name: 'Rahim', phone: '01712345678', password: 'secret1');
    await Hive.close();
    final reopened = AuthRepository(await AuthRepository.openBox());
    expect(reopened.currentUser()?.name, 'Rahim');
  });

  test('same phone cannot sign up twice', () async {
    await repo.signUp(name: 'A', phone: '01712345678', password: 'secret1');
    expect(
      () => repo.signUp(name: 'B', phone: '01712345678', password: 'secret2'),
      throwsA(isA<AuthException>().having((e) => e.failure, 'failure', AuthFailure.phoneTaken)),
    );
  });

  test('sign in checks the password', () async {
    await repo.signUp(name: 'A', phone: '01712345678', password: 'secret1');
    await repo.signOut();
    expect(repo.currentUser(), isNull);

    expect(
      () => repo.signIn(phone: '01712345678', password: 'wrong!'),
      throwsA(
        isA<AuthException>().having((e) => e.failure, 'failure', AuthFailure.invalidCredentials),
      ),
    );
    final user = await repo.signIn(phone: '01712345678', password: 'secret1');
    expect(repo.currentUser(), user);
  });

  test('unknown phone gives the same error as a wrong password', () async {
    expect(
      () => repo.signIn(phone: '01812345678', password: 'secret1'),
      throwsA(
        isA<AuthException>().having((e) => e.failure, 'failure', AuthFailure.invalidCredentials),
      ),
    );
  });

  test('works in memory without a box', () async {
    final memory = AuthRepository(null);
    await memory.signUp(name: 'A', phone: '01712345678', password: 'secret1');
    expect(memory.currentUser()?.name, 'A');
  });
}
