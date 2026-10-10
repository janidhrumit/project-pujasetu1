import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/app_failure.dart';
import '../../core/errors/failure_type.dart';
import '../../core/errors/result.dart';
import '../../core/storage/session_storage.dart';
import '../../models/app_user.dart';

abstract class UserRepository {
  Future<Result<AppUser>> getUserProfile(String userId);
  Future<Result<void>> updateUserProfile(AppUser user);
}

class UserRepositoryImpl implements UserRepository {
  final SessionStorage _sessionStorage;

  UserRepositoryImpl(this._sessionStorage);

  @override
  Future<Result<AppUser>> getUserProfile(String userId) async {
    try {
      final user = await _sessionStorage.getUser();
      if (user != null && user.id == userId) {
        return Result.success(user);
      }
      return Result.failure(
        AppFailure.notFound(message: 'User profile not found.'),
      );
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to retrieve user profile.',
          type: FailureType.unknown,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<void>> updateUserProfile(AppUser user) async {
    try {
      await _sessionStorage.saveUser(user);
      return Result.success(null);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to save updated profile.',
          type: FailureType.unknown,
          technicalDetails: e.toString(),
        ),
      );
    }
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final storage = ref.watch(sessionStorageProvider);
  return UserRepositoryImpl(storage);
});
