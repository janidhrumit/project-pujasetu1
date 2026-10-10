import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pujasetu1/core/constants/app_routes.dart';
import 'package:pujasetu1/core/router/app_router.dart';
import 'package:pujasetu1/features/auth/providers/auth_providers.dart';
import 'package:pujasetu1/models/app_user.dart';
import 'package:pujasetu1/models/user_role.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Router AuthGuard Redirect Unit Tests', () {
    late ProviderContainer container;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('redirects unauthenticated user accessing protected route to login', () {
      final notifier = container.read(routerNotifierProvider);
      final redirect = notifier.checkRedirect(AppRoutes.myBookings);

      expect(redirect, AppRoutes.login);
    });

    test('allows unauthenticated user accessing public routes', () {
      final notifier = container.read(routerNotifierProvider);

      expect(notifier.checkRedirect(AppRoutes.splash), isNull);
      expect(notifier.checkRedirect(AppRoutes.roleSelection), isNull);
      expect(notifier.checkRedirect(AppRoutes.login), isNull);
    });

    test('redirects authenticated devotee from login to userHome', () {
      final notifier = container.read(routerNotifierProvider);

      // Authenticate devotee
      container.read(authControllerProvider.notifier).updateUser(
            const AppUser(
              id: '2',
              name: 'Devotee',
              email: 'user@test.com',
              phone: '8888888888',
              role: UserRole.user,
            ),
          );

      final redirect = notifier.checkRedirect(AppRoutes.login);
      expect(redirect, AppRoutes.userHome);
    });

    test('redirects devotee attempting to access panditDashboard to userHome', () {
      final notifier = container.read(routerNotifierProvider);

      // Authenticate devotee
      container.read(authControllerProvider.notifier).updateUser(
            const AppUser(
              id: '2',
              name: 'Devotee',
              email: 'user@test.com',
              phone: '8888888888',
              role: UserRole.user,
            ),
          );

      final redirect = notifier.checkRedirect(AppRoutes.panditDashboard);
      expect(redirect, AppRoutes.userHome);
    });

    test('redirects authenticated pandit from login to panditDashboard', () {
      final notifier = container.read(routerNotifierProvider);

      // Authenticate pandit
      container.read(authControllerProvider.notifier).updateUser(
            const AppUser(
              id: 'p1',
              name: 'Pandit Yogeshbhai Jani',
              email: 'pandit@test.com',
              phone: '+917861908681',
              role: UserRole.pandit,
            ),
          );

      final redirect = notifier.checkRedirect(AppRoutes.login);
      expect(redirect, AppRoutes.panditDashboard);
    });
  });
}
