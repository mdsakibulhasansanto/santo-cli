import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/cache/cache_store.dart';
import 'core/cache/hive_service.dart';
import 'core/config/env.dart';
import 'core/preferences/app_preferences.dart';
import 'feature/auth/repository/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Optional until a .env file is added to the project and to pubspec assets.
  await dotenv.load(fileName: Env.fileName, isOptional: true);
  await HiveService.init();
  final authBox = await AuthRepository.openBox();
  runApp(
    ProviderScope(
      overrides: [
        appPreferencesProvider.overrideWithValue(AppPreferences.load()),
        cacheStoreProvider.overrideWithValue(openCacheStore()),
        authBoxProvider.overrideWithValue(authBox),
      ],
      child: const CustomerApp(),
    ),
  );
}
