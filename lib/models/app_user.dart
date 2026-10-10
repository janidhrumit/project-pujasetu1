import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_role.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

@freezed
class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String name,
    required String email,
    required String phone,
    required UserRole role,
    String? photoAsset,
    String? address,
    String? city,
    String? state,
    String? pincode,
    String? preferredLanguage,
  }) = _AppUser;

  const AppUser._();

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);

  factory AppUser.fromMap(Map<String, dynamic> map) {
    final roleStr = map['role'] ?? 'user';
    final role = UserRole.values.firstWhere(
      (e) => e.name == roleStr,
      orElse: () => UserRole.user,
    );

    return AppUser(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: role,
      photoAsset: map['photoAsset'],
      address: map['address'],
      city: map['city'],
      state: map['state'],
      pincode: map['pincode'],
      preferredLanguage: map['preferredLanguage'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role.name,
      'photoAsset': photoAsset,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
      'preferredLanguage': preferredLanguage,
    };
  }
}
