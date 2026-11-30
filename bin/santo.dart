import 'dart:io';

import 'package:args/args.dart';
import 'package:santo/santo.dart';

const String version = '0.1.1';

ArgParser _createParser() => ArgParser()
  ..addOption('org', defaultsTo: 'com.example', help: 'Reverse domain for the app id.')
  ..addOption(
    'flutter',
    defaultsTo: 'stable',
    help: 'Flutter version to pin with FVM (stable, beta, 3.38.0, ...).',
  )
  ..addOption('app-name', help: 'Name shown to users. Defaults to the project name in Title Case.')
  ..addOption('output', abbr: 'o', defaultsTo: '.', help: 'Folder to create the project in.')
  ..addMultiOption(
    'platforms',
    defaultsTo: ['android', 'ios'],
    allowed: ['android', 'ios', 'web', 'linux', 'macos', 'windows'],
    help: 'Platforms to create.',
  )
  ..addFlag(
    'latest',
    negatable: false,
    help: "Add the newest version of each package instead of the template's tested ones.",
  )
  ..addFlag('help', abbr: 'h', negatable: false);

void _usage(ArgParser create) {
  stdout.writeln('''
santo $version: create a Flutter app from the starter template.

Usage:
  santo create <app_name> [options]

What you get: Riverpod, go_router, Hive local login (sign up / sign in /
sign out), Bangla + English, light / dark theme, ScreenUtil, and the
Flutter SDK pinned with FVM. Every package is added for you.

Options for create:
${create.usage}

Example:
  santo create my_shop --org com.mycompany --app-name "My Shop"''');
}

Future<void> main(List<String> args) async {
  final create = _createParser();
  final parser = ArgParser()
    ..addFlag('version', abbr: 'v', negatable: false)
    ..addFlag('help', abbr: 'h', negatable: false)
    ..addCommand('create', create);

  final ArgResults results;
  try {
    results = parser.parse(args);
  } on FormatException catch (e) {
    stderr.writeln(e.message);
    _usage(create);
    exit(64);
  }

  if (results.flag('version')) {
    stdout.writeln(version);
    return;
  }
  final command = results.command;
  if (command == null || results.flag('help') || command.flag('help')) {
    _usage(create);
    return;
  }
  if (command.rest.length != 1) {
    stderr.writeln('Give one app name, e.g. santo create my_shop');
    exit(64);
  }

  final code = await ProjectCreator().create(
    CreateOptions(
      name: command.rest.single,
      outputDirectory: command.option('output')!,
      org: command.option('org')!,
      flutterVersion: command.option('flutter')!,
      displayName: command.option('app-name'),
      latest: command.flag('latest'),
      platforms: command.multiOption('platforms'),
    ),
  );
  exit(code);
}
