import 'package:amarbazar_customer_app/app.dart';
import 'package:amarbazar_customer_app/core/router/route_paths.dart';
import 'package:amarbazar_customer_app/feature/auth/views/screen/signInScreen.dart';
import 'package:amarbazar_customer_app/feature/auth/views/screen/sign_up_screen.dart';
import 'package:amarbazar_customer_app/feature/home/views/home_screen.dart';
import 'package:amarbazar_customer_app/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  // Tests have no network: use the fallback font instead of downloading.
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<ProviderContainer> pumpApp(WidgetTester tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const CustomerApp()),
    );
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('signed out: opens on sign in', (tester) async {
    await pumpApp(tester);
    expect(find.byType(SignInScreen), findsOneWidget);
  });

  testWidgets('sign up → home → sign out → sign in again', (tester) async {
    final container = await pumpApp(tester);
    final router = container.read(routerProvider);

    router.go(AppRoutes.signUp);
    await tester.pumpAndSettle();
    expect(find.byType(SignUpScreen), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Rahim');
    await tester.enterText(fields.at(1), '01712345678');
    await tester.enterText(fields.at(2), 'secret1');
    await tester.enterText(fields.at(3), 'secret1');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.byType(OutlinedButton));
    await tester.pumpAndSettle();
    expect(find.byType(SignInScreen), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), '01712345678');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret1');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(router.state.matchedLocation, RoutePaths.home);
  });

  testWidgets('wrong password shows an error and stays on sign in', (tester) async {
    await pumpApp(tester);
    await tester.enterText(find.byType(TextFormField).at(0), '01712345678');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret1');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.byType(SignInScreen), findsOneWidget);
    expect(find.textContaining('ভুল'), findsOneWidget); // default language is Bangla
  });
}
