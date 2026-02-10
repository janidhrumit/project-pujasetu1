import '../models/app_user.dart';
import '../models/user_role.dart';

class AuthService {
  Future<AppUser?> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final e = email.trim().toLowerCase();
    final p = password.trim();

    /// ✅ Pandit
    if (e == 'pandit@test.com' && p == '123456') {
      return AppUser(
        id: '1',
        name: 'Pandit Ji',
        email: e,
        phone: '9999999999', // ⭐ ADD THIS
        role: UserRole.pandit,
      );
    }

    /// ✅ User
    if (e == 'user@test.com' && p == '123456') {
      return AppUser(
        id: '2',
        name: 'Devotee',
        email: e,
        phone: '8888888888', // ⭐ ADD THIS
        role: UserRole.user,
      );
    }

    return null;
  }
}
