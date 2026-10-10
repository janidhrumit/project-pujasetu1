import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/app_user.dart';
import '../../models/user_role.dart';

/// Local session and preference storage using SharedPreferences.
class SessionStorage {
  static const String _keyUser = 'pujasetu_current_user';
  static const String _keyRole = 'pujasetu_user_role';
  static const String _keyToken = 'pujasetu_auth_token';

  final SharedPreferences? _prefs;

  SessionStorage([this._prefs]);

  /// Get or initialize preferences
  Future<SharedPreferences> _getPrefs() async {
    final prefs = _prefs;
    if (prefs != null) return prefs;
    return await SharedPreferences.getInstance();
  }

  /// Persist current authenticated user
  Future<void> saveUser(AppUser user) async {
    final prefs = await _getPrefs();
    await prefs.setString(_keyUser, jsonEncode(user.toMap()));
    await prefs.setString(_keyRole, user.role.name);
  }

  /// Retrieve saved user (if any)
  Future<AppUser?> getUser() async {
    try {
      final prefs = await _getPrefs();
      final userStr = prefs.getString(_keyUser);
      if (userStr == null || userStr.isEmpty) return null;
      final map = jsonDecode(userStr) as Map<String, dynamic>;
      return AppUser.fromMap(map);
    } catch (_) {
      return null;
    }
  }

  /// Retrieve saved role (if user is saved)
  Future<UserRole?> getRole() async {
    try {
      final prefs = await _getPrefs();
      final roleStr = prefs.getString(_keyRole);
      if (roleStr == null) return null;
      return UserRole.values.firstWhere(
        (r) => r.name == roleStr,
        orElse: () => UserRole.user,
      );
    } catch (_) {
      return null;
    }
  }

  /// Save token
  Future<void> saveToken(String token) async {
    final prefs = await _getPrefs();
    await prefs.setString(_keyToken, token);
  }

  /// Get token
  Future<String?> getToken() async {
    final prefs = await _getPrefs();
    return prefs.getString(_keyToken);
  }

  /// Clear all session data upon logout
  Future<void> clearSession() async {
    final prefs = await _getPrefs();
    await prefs.remove(_keyUser);
    await prefs.remove(_keyRole);
    await prefs.remove(_keyToken);
  }
}

final sessionStorageProvider = Provider<SessionStorage>((ref) {
  return SessionStorage();
});
