import 'dart:io';

import 'package:amarbazar_customer_app/core/cache/cache_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive_ce.dart';

void main() {
  late Directory dir;
  late CacheStore cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('hive_test');
    Hive.init(dir.path);
    cache = CacheStore(await Hive.openBox<Map>('cache'));
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  test('saves and reads JSON', () async {
    await cache.put('profile', {'name': 'Rahim', 'age': 30});
    expect(cache.getJson('profile'), {'name': 'Rahim', 'age': 30});
  });

  test('expired value comes back null', () async {
    await cache.put('k', 'v', ttl: const Duration(milliseconds: 1));
    await Future<void>.delayed(const Duration(milliseconds: 5));
    expect(cache.get<String>('k'), isNull);
  });

  test('clear removes everything', () async {
    await cache.put('a', 1);
    await cache.clear();
    expect(cache.has('a'), isFalse);
  });
}
