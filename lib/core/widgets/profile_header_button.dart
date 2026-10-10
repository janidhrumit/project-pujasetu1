import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_providers.dart';
import '../../features/user/providers/user_providers.dart';
import '../../models/user_role.dart';
import '../../theme/app_theme.dart';
import '../constants/app_routes.dart';

/// Top App Bar Right-Side Profile Avatar Button (Replaces Notification Button)
class ProfileHeaderButton extends ConsumerWidget {
  const ProfileHeaderButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    final isPandit = user?.role == UserRole.pandit;

    // Get current photo
    final panditListAsync = ref.watch(panditListProvider);
    final currentPandit = panditListAsync.maybeWhen(
      data: (list) => list.isNotEmpty ? list.first : null,
      orElse: () => null,
    );

    final photoAsset = isPandit
        ? (currentPandit?.photoAsset ?? 'assets/images/pandit1.JPG')
        : user?.photoAsset;

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Tooltip(
        message: isPandit ? 'Pandit Profile' : 'Devotee Profile',
        child: InkWell(
          onTap: () {
            if (isPandit) {
              context.push(AppRoutes.panditProfile);
            } else {
              context.push(AppRoutes.userProfile);
            }
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.gold, width: 1.8),
              boxShadow: [
                BoxShadow(
                  color: AppColors.saffron.withValues(alpha: 0.4),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: AppColors.cardDark,
              child: ClipOval(
                child: photoAsset != null && photoAsset.isNotEmpty
                    ? Image.asset(
                        photoAsset,
                        width: 34,
                        height: 34,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.person,
                          color: AppColors.saffron,
                          size: 20,
                        ),
                      )
                    : const Icon(
                        Icons.person,
                        color: AppColors.saffron,
                        size: 20,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
