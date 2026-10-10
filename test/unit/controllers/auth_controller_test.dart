import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pujasetu1/core/storage/session_storage.dart';
import 'package:pujasetu1/data/repositories/auth_repository.dart';
import 'package:pujasetu1/features/auth/providers/auth_providers.dart';
import 'package:pujasetu1/models/user_role.dart';
import 'package:pujasetu1/services/auth_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SessionStorage sessionStorage;
  late AuthRepository authRepository;
  late AuthController authController;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    sessionStorage = SessionStorage(prefs);
    authRepository = AuthRepositoryImpl(
      authService: AuthService(),
      sessionStorage: sessionStorage,
    );
    authController = AuthController(authRepository);
  });

  group('AuthController Unit Tests', () {
    test('initial state is unauthenticated', () {
      expect(authController.state.isAuthenticated, isFalse);
      expect(authController.state.user, isNull);
      expect(authController.state.isLoading, isFalse);
    });

    test('login with valid devotee credentials authenticates state and returns role', () async {
      final role = await authController.login(
        email: 'user@test.com',
        password: '123456',
      );

      expect(role, UserRole.user);
      expect(authController.state.isAuthenticated, isTrue);
      expect(authController.state.user?.email, 'user@test.com');
      expect(authController.state.error, isNull);
    });

    test('login with invalid credentials sets error message and returns null', () async {
      final role = await authController.login(
        email: 'invalid@user.com',
        password: 'badpassword',
      );

      expect(role, isNull);
      expect(authController.state.isAuthenticated, isFalse);
      expect(authController.state.error, isNotNull);
    });

    test('logout clears user state', () async {
      await authController.login(email: 'user@test.com', password: '123456');
      expect(authController.state.isAuthenticated, isTrue);

      await authController.logout();
      expect(authController.state.isAuthenticated, isFalse);
      expect(authController.state.user, isNull);
    });
  });
}
