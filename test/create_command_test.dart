import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:santo/santo.dart';
import 'package:test/test.dart';

void main() {
  late Directory tmp;

  setUp(() => tmp = Directory.systemTemp.createTempSync('santo_test'));
  tearDown(() => tmp.deleteSync(recursive: true));

  test('package names', () {
    expect(isValidPackageName('my_shop'), isTrue);
    expect(isValidPackageName('MyShop'), isFalse);
    expect(isValidPackageName('1shop'), isFalse);
    expect(isValidPackageName('flutter'), isFalse);
  });

  test('title from the name', () {
    expect(const CreateOptions(name: 'my_shop').title, 'My Shop');
    expect(const CreateOptions(name: 'my_shop', displayName: 'Shop BD').title, 'Shop BD');
  });

  test('bundle has the login feature and every package', () {
    expect(templateFiles.keys, contains('lib/feature/auth/repository/auth_repository.dart'));
    expect(templateFiles.keys, contains('assets/icons/lock.svg'));
    expect(templateFiles.keys.where((k) => k.startsWith('lib/l10n/generated')), isEmpty);
    expect(templateDependencies.keys, containsAll(['flutter_riverpod', 'go_router', 'hive_ce']));
  });

  test('runs fvm steps in order and writes the template', () async {
    final calls = <String>[];
    final options = CreateOptions(name: 'my_shop', outputDirectory: tmp.path);
    final creator = ProjectCreator(
      log: (_) {},
      run: (exe, args, {workingDirectory}) async {
        calls.add('$exe ${args.take(3).join(' ')}');
        // Stand in for `flutter create`.
        if (args.first == 'spawn') {
          Directory(options.directory).createSync(recursive: true);
          File(p.join(options.directory, 'pubspec.yaml')).writeAsStringSync(
            'name: my_shop\ndescription: "A new Flutter project."\n\nflutter:\n  uses-material-design: true\n',
          );
        }
        return 0;
      },
    );

    expect(await creator.create(options), 0);
    expect(calls, [
      'fvm --version',
      'fvm spawn stable create',
      'fvm use stable --force',
      'fvm flutter pub add',
      'fvm flutter pub get',
      'fvm flutter gen-l10n',
    ]);

    final pubspec = File(p.join(options.directory, 'pubspec.yaml')).readAsStringSync();
    expect(pubspec, contains('generate: true'));
    expect(pubspec, contains('- assets/icons/'));
    expect(pubspec, contains('description: "My Shop"'));

    final test = File(p.join(options.directory, 'test', 'widget_test.dart')).readAsStringSync();
    expect(test, contains('package:my_shop/'));
    expect(test, isNot(contains('package:amarbazar_customer_app/')));

    final config = File(
      p.join(options.directory, 'lib', 'core', 'constants', 'app_config.dart'),
    ).readAsStringSync();
    expect(config, contains('appName = "My Shop"'));
  });

  test('refuses a folder that is not empty', () async {
    final options = CreateOptions(name: 'my_shop', outputDirectory: tmp.path);
    Directory(options.directory).createSync();
    File(p.join(options.directory, 'x')).writeAsStringSync('x');
    final creator = ProjectCreator(log: (_) {}, run: (exe, args, {workingDirectory}) async => 0);
    expect(await creator.create(options), isNot(0));
  });
}
