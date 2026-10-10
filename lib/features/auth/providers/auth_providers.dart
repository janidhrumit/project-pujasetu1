import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../models/app_user.dart';
import '../../../models/user_role.dart';
import '../../../services/auth_service.dart';

/// Legacy provider preserved for compatibility
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

class AuthState {
  final bool isLoading;
  final AppUser? user;
  final String? error;

  bool get isAuthenticated => user != null;

  const AuthState({
    this.isLoading = false,
    this.user,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    AppUser? user,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error,
    );
  }

  const AuthState.unauthenticated() : this(isLoading: false, user: null);
}

class AuthController extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthController(this._repository) : super(const AuthState.unauthenticated()) {
    restoreSession();
  }

  /// Restore user session from persistent storage on app launch
  Future<void> restoreSession() async {
    try {
      final user = await _repository.getCurrentUser();
      if (user != null) {
        state = AuthState(isLoading: false, user: user);
      }
    } catch (_) {
      // Ignored: app starts unauthenticated if reading storage fails
    }
  }

  Future<UserRole?> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repository.login(email: email, password: password);

    return result.when(
      success: (user) {
        state = AuthState(isLoading: false, user: user);
        return user.role;
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
        return null;
      },
    );
  }

  Future<UserRole?> loginWithGoogle({required UserRole selectedRole}) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repository.signInWithGoogle(selectedRole: selectedRole);

    return result.when(
      success: (user) {
        state = AuthState(isLoading: false, user: user);
        return user.role;
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
        return null;
      },
    );
  }

  Future<UserRole?> registerUser({
    required String name,
    required String email,
    required String phone,
    String? city,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repository.registerUser(
      name: name,
      email: email,
      phone: phone,
      city: city,
    );

    return result.when(
      success: (user) {
        state = AuthState(isLoading: false, user: user);
        return user.role;
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
        return null;
      },
    );
  }

  void updateUser(AppUser updatedUser) {
    state = state.copyWith(user: updatedUser);
    _repository.saveUser(updatedUser);
  }

  Future<void> logout() async {
    await _repository.logout();
    state = const AuthState.unauthenticated();
  }
}

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthController(repo);
});

final selectedRoleProvider = StateProvider<UserRole?>((ref) => null);
