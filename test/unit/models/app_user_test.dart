import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/models/app_user.dart';
import 'package:pujasetu1/models/user_role.dart';

void main() {
  group('AppUser Model Tests', () {
    test('creates AppUser correctly and verifies copyWith', () {
      const user = AppUser(
        id: 'u1',
        name: 'Dhrumit Jani',
        email: 'dhrumit@test.com',
        phone: '+919999999999',
        role: UserRole.user,
        city: 'Bhavnagar',
      );

      expect(user.id, 'u1');
      expect(user.name, 'Dhrumit Jani');
      expect(user.role, UserRole.user);

      final updated = user.copyWith(name: 'Dhrumit Y. Jani');
      expect(updated.name, 'Dhrumit Y. Jani');
      expect(updated.id, 'u1');
      expect(updated.city, 'Bhavnagar');
    });

    test('toMap and fromMap preserves all fields correctly', () {
      const user = AppUser(
        id: 'p1',
        name: 'Pandit Yogeshbhai Jani',
        email: 'pandit@test.com',
        phone: '+917861908681',
        role: UserRole.pandit,
        city: 'Bhavnagar',
        state: 'Gujarat',
      );

      final map = user.toMap();
      final restored = AppUser.fromMap(map);

      expect(restored.id, user.id);
      expect(restored.name, user.name);
      expect(restored.email, user.email);
      expect(restored.role, UserRole.pandit);
      expect(restored.city, 'Bhavnagar');
      expect(restored.state, 'Gujarat');
    });

    test('falls back to UserRole.user when role string is unrecognized', () {
      final map = {
        'id': '99',
        'name': 'Unknown Role Devotee',
        'email': 'unknown@test.com',
        'phone': '1234567890',
        'role': 'non_existent_role',
      };

      final user = AppUser.fromMap(map);
      expect(user.role, UserRole.user);
    });
  });
}
