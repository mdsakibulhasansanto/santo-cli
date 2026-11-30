import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'template_bundle.g.dart';

/// Runs a program and returns its exit code.
typedef ProcessRunner =
    Future<int> Function(String executable, List<String> arguments, {String? workingDirectory});

final RegExp _packageName = RegExp(r'^[a-z][a-z0-9_]*$');

/// Reserved words pub does not allow as package names (the common ones).
const _reserved = {'flutter', 'dart', 'test', 'santo', 'class', 'void', 'import', 'library'};

bool isValidPackageName(String name) => _packageName.hasMatch(name) && !_reserved.contains(name);

class CreateOptions {
  const CreateOptions({
    required this.name,
    this.outputDirectory = '.',
    this.org = 'com.example',
    this.flutterVersion = 'stable',
    this.displayName,
    this.latest = false,
    this.platforms = const ['android', 'ios'],
  });

  /// Package name: lowercase_with_underscores.
  final String name;
  final String outputDirectory;
  final String org;

  /// Any version FVM understands: `stable`, `beta`, `3.38.0`, ...
  final String flutterVersion;

  /// App name shown to users. Defaults to [name] in Title Case.
  final String? displayName;

  /// Add the newest version of every package instead of the template's
  /// tested constraints.
  final bool latest;
  final List<String> platforms;

  String get directory => p.join(outputDirectory, name);

  String get title =>
      displayName ??
      name.split('_').where((w) => w.isNotEmpty).map((w) => w[0].toUpperCase() + w.substring(1)).join(' ');
}

/// Builds a new app: `flutter create` through FVM, then the template files
/// and packages on top.
class ProjectCreator {
  ProjectCreator({ProcessRunner? run, void Function(String)? log})
    : _run = run ?? _defaultRun,
      _log = log ?? stdout.writeln;

  final ProcessRunner _run;
  final void Function(String) _log;

  static const String _fvm = 'fvm';

  Future<int> create(CreateOptions o) async {
    if (!isValidPackageName(o.name)) {
      _log('✗ "${o.name}" is not a valid package name. Use lowercase_with_underscores, e.g. my_shop.');
      return 64;
    }
    final dir = Directory(o.directory);
    if (dir.existsSync() && dir.listSync().isNotEmpty) {
      _log('✗ ${dir.path} already exists and is not empty.');
      return 73;
    }

    _step('Checking FVM');
    if (await _tryRun(_fvm, ['--version']) != 0) {
      _log('✗ FVM was not found. Install it first:\n'
          '    dart pub global activate fvm\n'
          '  or see https://fvm.app/documentation/getting-started/installation');
      return 69;
    }

    _step('Creating the Flutter project with Flutter ${o.flutterVersion} (fvm spawn)');
    var code = await _run(_fvm, [
      'spawn',
      o.flutterVersion,
      'create',
      '--org',
      o.org,
      '--project-name',
      o.name,
      '--platforms',
      o.platforms.join(','),
      '--no-pub',
      o.directory,
    ]);
    if (code != 0) return _fail('flutter create', code);

    _step('Pinning Flutter ${o.flutterVersion} for this project (.fvmrc)');
    code = await _run(_fvm, [
      'use',
      o.flutterVersion,
      '--force',
      '--skip-pub-get',
    ], workingDirectory: o.directory);
    if (code != 0) return _fail('fvm use', code);
    _ensureGitignore(o.directory);

    _step('Copying the template (${templateFiles.length} files)');
    writeTemplate(o);

    _step('Adding packages (${templateDependencies.length + templateDevDependencies.length})');
    code = await _run(_fvm, [
      'flutter',
      'pub',
      'add',
      ...templateDependencies.entries.map((e) => _addArg(e.key, e.value, o.latest)),
      ...templateDevDependencies.entries.map((e) => 'dev:${_addArg(e.key, e.value, o.latest)}'),
    ], workingDirectory: o.directory);
    if (code != 0) return _fail('flutter pub add', code);
    patchPubspec(o.directory, o.title);

    _step('Generating translations and getting packages');
    code = await _run(_fvm, ['flutter', 'pub', 'get'], workingDirectory: o.directory);
    if (code != 0) return _fail('flutter pub get', code);
    code = await _run(_fvm, ['flutter', 'gen-l10n'], workingDirectory: o.directory);
    if (code != 0) return _fail('flutter gen-l10n', code);

    _log('''

✓ ${o.title} is ready in ${o.directory}

  cd ${o.directory}
  fvm flutter run

Start here:
  lib/core/theme/theme_config.dart   colours, fonts, text styles
  lib/core/constants/app_config.dart app name and settings
  lib/l10n/app_en.arb, app_bn.arb    texts (English / Bangla)
  lib/routing/app_routes.dart        screens and the login guard
''');
    return 0;
  }

  /// Writes every template file into the new project, renamed for it.
  void writeTemplate(CreateOptions o) {
    for (final MapEntry(key: path, value: contents) in templateFiles.entries) {
      final file = File(p.joinAll([o.directory, ...p.posix.split(path)]));
      file.parent.createSync(recursive: true);
      file.writeAsStringSync(renameContents(contents, o));
    }
  }

  /// Points package imports at the new package and sets the app name.
  static String renameContents(String contents, CreateOptions o) => contents
      .replaceAll('package:$templatePackageName/', 'package:${o.name}/')
      .replaceAll(
        "static const String appName = 'AmarBazar';",
        'static const String appName = ${jsonEncode(o.title).replaceAll(r'$', r'\$')};',
      );

  /// Turns on code generation for translations and lists the icon assets.
  static void patchPubspec(String directory, String title) {
    final file = File(p.join(directory, 'pubspec.yaml'));
    var text = file.readAsStringSync();
    text = text.replaceFirst(RegExp(r'^description: .*$', multiLine: true), 'description: "$title"');
    const marker = 'uses-material-design: true';
    if (!text.contains('generate: true')) {
      text = text.replaceFirst(marker, '$marker\n  generate: true');
    }
    if (!text.contains('assets/icons/')) {
      text = text.replaceFirst('generate: true', 'generate: true\n\n  assets:\n    - assets/icons/');
    }
    file.writeAsStringSync(text);
  }

  static String _addArg(String name, String constraint, bool latest) {
    if (constraint.startsWith('sdk:')) {
      return '$name:${jsonEncode({'sdk': constraint.substring(4)})}';
    }
    return latest || constraint == 'any' ? name : '$name:$constraint';
  }

  static void _ensureGitignore(String directory) {
    final file = File(p.join(directory, '.gitignore'));
    final text = file.existsSync() ? file.readAsStringSync() : '';
    if (!text.contains('.fvm/')) {
      file.writeAsStringSync('$text\n# FVM\n.fvm/\n.env\n');
    }
  }

  void _step(String message) => _log('\n• $message');

  int _fail(String what, int code) {
    _log('✗ $what failed (exit code $code).');
    return code;
  }

  Future<int> _tryRun(String exe, List<String> args) async {
    try {
      return await _run(exe, args);
    } on ProcessException {
      return -1;
    }
  }

  static Future<int> _defaultRun(
    String executable,
    List<String> arguments, {
    String? workingDirectory,
  }) async {
    final process = await Process.start(
      executable,
      arguments,
      workingDirectory: workingDirectory,
      runInShell: Platform.isWindows,
    );
    // No keyboard input: FVM and Flutter must not stop to ask questions.
    await process.stdin.close();
    await Future.wait([stdout.addStream(process.stdout), stderr.addStream(process.stderr)]);
    return process.exitCode;
  }
}
