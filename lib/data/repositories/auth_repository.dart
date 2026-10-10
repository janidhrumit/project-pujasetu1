import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/app_failure.dart';
import '../../core/errors/failure_type.dart';
import '../../core/errors/result.dart';
import '../../core/storage/session_storage.dart';
import '../../models/app_user.dart';
import '../../models/user_role.dart';
import '../../services/auth_service.dart';

abstract class AuthRepository {
  Future<Result<AppUser>> login({
    required String email,
    required String password,
  });

  Future<Result<AppUser>> signInWithGoogle({
    required UserRole selectedRole,
  });

  Future<Result<AppUser>> registerUser({
    required String name,
    required String email,
    required String phone,
    String? city,
  });

  Future<Result<void>> logout();

  Future<AppUser?> getCurrentUser();
  Future<UserRole?> getCurrentRole();
  Future<void> saveUser(AppUser user);
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;
  final SessionStorage _sessionStorage;

  AuthRepositoryImpl({
    required AuthService authService,
    required SessionStorage sessionStorage,
  })  : _authService = authService,
        _sessionStorage = sessionStorage;

  @override
  Future<Result<AppUser>> login({
    required String email,
    required String password,
  }) async {
    try {
      final trimmedEmail = email.trim();
      final trimmedPassword = password.trim();

      if (trimmedEmail.isEmpty || trimmedPassword.isEmpty) {
        return Result.failure(
          AppFailure.validation(
            message: 'Email and password cannot be empty.',
          ),
        );
      }

      final user = await _authService.login(
        email: trimmedEmail,
        password: trimmedPassword,
      );

      if (user == null) {
        return Result.failure(
          AppFailure.unauthorized(
            message: 'Invalid email or password. Please check credentials.',
          ),
        );
      }

      await _sessionStorage.saveUser(user);
      return Result.success(user);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'An unexpected error occurred during login. Please try again.',
          type: FailureType.unknown,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<AppUser>> signInWithGoogle({
    required UserRole selectedRole,
  }) async {
    try {
      final user = await _authService.signInWithGoogle(selectedRole: selectedRole);
      if (user == null) {
        return Result.failure(
          const AppFailure(
            message: 'Google Sign-In was cancelled.',
            type: FailureType.cancelled,
          ),
        );
      }

      await _sessionStorage.saveUser(user);
      return Result.success(user);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Google Sign-In failed. Please try again.',
          type: FailureType.network,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<AppUser>> registerUser({
    required String name,
    required String email,
    required String phone,
    String? city,
  }) async {
    try {
      final user = await _authService.registerUser(
        name: name,
        email: email,
        phone: phone,
        city: city,
      );
      await _sessionStorage.saveUser(user);
      return Result.success(user);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to register account. Please try again.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _authService.signOut();
      await _sessionStorage.clearSession();
      return Result.success(null);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Logout failed. Please try again.',
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<AppUser?> getCurrentUser() async {
    return await _sessionStorage.getUser();
  }

  @override
  Future<UserRole?> getCurrentRole() async {
    return await _sessionStorage.getRole();
  }

  @override
  Future<void> saveUser(AppUser user) async {
    await _sessionStorage.saveUser(user);
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authService = AuthService();
  final sessionStorage = ref.watch(sessionStorageProvider);
  return AuthRepositoryImpl(
    authService: authService,
    sessionStorage: sessionStorage,
  );
});
