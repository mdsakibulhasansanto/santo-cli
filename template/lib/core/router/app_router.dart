import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../feature/auth/views/screen/signInScreen.dart';
import 'route_paths.dart';

GoRoute _route(String path, String name, Widget screen) {
  return GoRoute(path: path, name: name, builder: (context, state) => screen);
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RoutePaths.login,
    routes: [
      _route(RoutePaths.login, RouteNames.login, const SignInScreen()),
      // Add new feature routes here as they are built.
    ],
  );
});
