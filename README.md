# santo

Create a ready-to-run Flutter app in one command. The Flutter SDK is pinned
with [FVM](https://fvm.app), and every package the template needs is added
for you.

```bash
dart pub global activate santo
santo create my_shop --org com.mycompany --app-name "My Shop"
cd my_shop
fvm flutter run
```

Prefer GitHub? The same app is a template repo:
[santo-template](https://github.com/mdsakibulhasansanto/santo-template)
(click **Use this template**).

## What you get

- **Local login with Hive**: sign up, sign in, stay signed in after a
  restart, sign out. No server or database. Passwords are salted and hashed.
- **Riverpod 3** for state, **go_router** with a login guard.
- **Bangla + English** (`flutter gen-l10n`); Bangla is the default.
- **Light and dark theme** from one file (`lib/core/theme/theme_config.dart`).
- **ScreenUtil**, Google Fonts, SVG icons, Dio, dotenv, image picker.
- Tests for the login flow.

## Requirements

- [FVM](https://fvm.app/documentation/getting-started/installation)
  (`dart pub global activate fvm`)
- Dart 3.6 or newer to run `santo` itself

## Options

| Option | Default | |
|---|---|---|
| `--org` | `com.example` | Reverse domain for the app id |
| `--flutter` | `stable` | Flutter version for FVM: `stable`, `beta`, `3.38.0`, ... |
| `--app-name` | name in Title Case | App name shown to users |
| `-o, --output` | `.` | Folder to create the project in |
| `--platforms` | `android,ios` | Any of android, ios, web, linux, macos, windows |
| `--latest` | off | Newest version of each package instead of the tested ones |

## What `santo create` does

1. `fvm spawn <flutter> create ...` makes a plain Flutter project.
2. `fvm use <flutter>` pins the SDK in `.fvmrc`.
3. The template files go on top (`lib/`, `test/`, `assets/icons/`, `l10n.yaml`).
4. `fvm flutter pub add ...` adds every package.
5. `fvm flutter pub get` and `fvm flutter gen-l10n` finish it.

## Project layout

```
lib/
  core/        theme, constants, widgets, cache, preferences (shared)
  feature/
    auth/      model, repository (Hive), riverpod, views
    home/      starter home screen
  routing/     routes and the login guard
  l10n/        app_en.arb, app_bn.arb
```

## For maintainers

The template is the Flutter app in [`template/`](template/). After changing
it, rebuild the bundle and publish:

```bash
cd santo
dart run tool/bundle_template.dart
dart test
dart pub publish --dry-run
dart pub publish
```

## License

MIT
