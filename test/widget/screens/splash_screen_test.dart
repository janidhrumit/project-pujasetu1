import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pujasetu1/core/constants/app_routes.dart';
import 'package:pujasetu1/features/splash/presentation/splash_screen.dart';

void main() {
  group('SplashScreen Widget Tests', () {
    testWidgets('renders brand title and spiritual tagline', (tester) async {
      final router = GoRouter(
        initialLocation: AppRoutes.splash,
        routes: [
          GoRoute(
            path: AppRoutes.splash,
            builder: (_, __) => const SplashScreen(),
          ),
          GoRoute(
            path: AppRoutes.roleSelection,
            builder: (_, __) => const Scaffold(body: Text('Role Selection')),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
        ),
      );

      // Verify title & sacred tagline
      expect(find.text('PujaSetu'), findsOneWidget);
      expect(find.text('“शुभ आरंभ, शुभ परिणाम”'), findsOneWidget);
      expect(find.text('Connecting devotees with trusted Pandit Ji'), findsOneWidget);

      // Advance timer to complete splash transition cleanly
      await tester.pump(const Duration(seconds: 4));
      await tester.pump();
    });
  });
}
