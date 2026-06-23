import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/app_user.dart';
import '../../../models/user_role.dart';
import '../../../services/auth_service.dart';
import '../../../features/auth/presentation/role_selection_screen.dart';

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
  final AuthService _service;

  AuthController(this._service) : super(const AuthState.unauthenticated());

  Future<UserRole?> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await _service.login(email: email, password: password);
      if (user == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Invalid email or password',
        );
        return null;
      }
      state = AuthState(isLoading: false, user: user);
      return user.role;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Something went wrong. Please try again.',
      );
      return null;
    }
  }

  void logout() {
    state = const AuthState.unauthenticated();
  }
}

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  final service = ref.watch(authServiceProvider);
  return AuthController(service);
});

final selectedRoleProvider = StateProvider<UserRole?>((ref) => null);

