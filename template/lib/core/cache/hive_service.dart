import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'hive_boxes.dart';

/// Starts Hive and opens every box once, before `runApp`.
abstract final class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox<String>(HiveBoxes.settings),
      Hive.openBox<Map>(HiveBoxes.cache),
    ]);
  }

  static Box<String> get settings => Hive.box<String>(HiveBoxes.settings);
  static Box<Map> get cache => Hive.box<Map>(HiveBoxes.cache);
}
