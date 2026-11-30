import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/router/route_paths.dart';
import '../feature/auth/riverpod/auth_notifier.dart';
import '../feature/auth/views/screen/signInScreen.dart';
import '../feature/auth/views/screen/sign_up_screen.dart';
import '../feature/home/views/home_screen.dart';

/// Routes that are not in core's [RoutePaths] yet.
abstract final class AppRoutes {
  static const String signUp = '/sign-up';
  static const String signUpName = 'signUp';

  /// Screens anyone can open without signing in.
  static const Set<String> public = {RoutePaths.login, signUp};
}

/// The app router, with an auth guard: signed out → sign in, signed in →
/// home. It lives outside `lib/core` so core stays untouched; core's
/// `appRouterProvider` is not used.
final routerProvider = Provider<GoRouter>((ref) {
  // GoRouter re-runs [redirect] whenever this changes.
  final signedIn = ValueNotifier<bool>(ref.read(authProvider).isSignedIn);
  ref.listen(authProvider.select((s) => s.isSignedIn), (_, next) => signedIn.value = next);
  ref.onDispose(signedIn.dispose);

  return GoRouter(
    initialLocation: RoutePaths.home,
    refreshListenable: signedIn,
    redirect: (context, state) {
      final isPublic = AppRoutes.public.contains(state.matchedLocation);
      if (!signedIn.value) return isPublic ? null : RoutePaths.login;
      return isPublic ? RoutePaths.home : null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        name: AppRoutes.signUpName,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: RoutePaths.home,
        name: RouteNames.home,
        builder: (context, state) => const HomeScreen(),
      ),
      // Add new feature routes here as they are built.
    ],
  );
});
