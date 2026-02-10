import 'user_role.dart';

class AppUser {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });
}

