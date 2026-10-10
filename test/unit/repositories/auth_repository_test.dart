import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pujasetu1/core/errors/failure_type.dart';
import 'package:pujasetu1/core/storage/session_storage.dart';
import 'package:pujasetu1/data/repositories/auth_repository.dart';
import 'package:pujasetu1/models/user_role.dart';
import 'package:pujasetu1/services/auth_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SessionStorage sessionStorage;
  late AuthRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    sessionStorage = SessionStorage(prefs);
    repository = AuthRepositoryImpl(
      authService: AuthService(),
      sessionStorage: sessionStorage,
    );
  });

  group('AuthRepository Unit Tests', () {
    test('login returns validation failure on empty credentials', () async {
      final result = await repository.login(email: '', password: '');

      expect(result.isFailure, isTrue);
      expect(result.failureOrNull?.type, FailureType.validation);
    });

    test('login succeeds for registered test pandit and persists session', () async {
      final result = await repository.login(
        email: 'pandit@test.com',
        password: '123456',
      );

      expect(result.isSuccess, isTrue);
      final user = result.dataOrNull;
      expect(user, isNotNull);
      expect(user!.role, UserRole.pandit);
      expect(user.email, 'pandit@test.com');

      // Verify saved in storage
      final savedUser = await sessionStorage.getUser();
      expect(savedUser, isNotNull);
      expect(savedUser!.id, user.id);
      expect(savedUser.role, UserRole.pandit);
    });

    test('login succeeds for registered test devotee user', () async {
      final result = await repository.login(
        email: 'user@test.com',
        password: '123456',
      );

      expect(result.isSuccess, isTrue);
      final user = result.dataOrNull;
      expect(user, isNotNull);
      expect(user!.role, UserRole.user);
    });

    test('login returns unauthorized failure on wrong credentials', () async {
      final result = await repository.login(
        email: 'wrong@test.com',
        password: 'badpassword',
      );

      expect(result.isFailure, isTrue);
      expect(result.failureOrNull?.type, FailureType.unauthorized);
    });

    test('logout clears persistent session', () async {
      // First log in
      await repository.login(email: 'user@test.com', password: '123456');
      expect(await sessionStorage.getUser(), isNotNull);

      // Now log out
      final logoutResult = await repository.logout();
      expect(logoutResult.isSuccess, isTrue);
      expect(await sessionStorage.getUser(), isNull);
    });
  });
}
