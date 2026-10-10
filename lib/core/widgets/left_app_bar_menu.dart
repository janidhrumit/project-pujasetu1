import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_routes.dart';
import '../widgets/language_selector_dialog.dart';
import '../../theme/app_theme.dart';
import '../../features/auth/providers/auth_providers.dart';

class LeftAppBarMenu extends ConsumerWidget {
  final bool isPandit;

  const LeftAppBarMenu({
    super.key,
    this.isPandit = false,
  });

  Future<void> _showLogoutDialog(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: AppColors.saffron.withValues(alpha: 0.5),
          ),
        ),
        title: const Row(
          children: [
            Icon(Icons.logout, color: Colors.redAccent),
            SizedBox(width: 10),
            Text('Log Out', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: const Text(
          'Are you sure you want to log out of your account?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      await ref.read(authControllerProvider.notifier).logout();
      if (context.mounted) {
        context.go(AppRoutes.roleSelection);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<String>(
      icon: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.saffron.withValues(alpha: 0.5),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.saffron.withValues(alpha: 0.3),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
        child: const Icon(
          Icons.menu_rounded,
          color: AppColors.saffron,
          size: 20,
        ),
      ),
      tooltip: 'Navigation Menu',
      color: AppColors.cardDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: AppColors.saffron.withValues(alpha: 0.4),
          width: 1.5,
        ),
      ),
      elevation: 12,
      onSelected: (value) {
        switch (value) {
          case 'language':
            LanguageSelectorDialog.show(context);
            break;
          case 'messages':
            context.push(AppRoutes.chatList);
            break;
          case 'notifications':
            context.push(AppRoutes.notifications);
            break;
          case 'bookings':
            if (isPandit) {
              context.push(AppRoutes.panditBookedAppointments);
            } else {
              context.push(AppRoutes.myBookings);
            }
            break;
          case 'payments':
            if (isPandit) {
              context.push(AppRoutes.panditPaymentHistory);
            } else {
              context.push(AppRoutes.userPaymentHistory);
            }
            break;
          case 'panchang':
            context.push(AppRoutes.panchang);
            break;
          case 'nearby':
            context.push(AppRoutes.nearbyPandits);
            break;
          case 'whatsapp':
            context.push(AppRoutes.whatsappAlerts);
            break;
          case 'profile':
            if (isPandit) {
              context.push(AppRoutes.panditProfile);
            } else {
              context.push(AppRoutes.userProfile);
            }
            break;
          case 'logout':
            _showLogoutDialog(context, ref);
            break;
        }
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        /// MENU HEADER
        PopupMenuItem<String>(
          enabled: false,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.saffron.withValues(alpha: 0.3)),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.self_improvement, color: AppColors.saffron, size: 20),
                const SizedBox(width: 8),
                Text(
                  isPandit ? 'Pandit Menu' : 'Devotee Menu',
                  style: const TextStyle(
                    color: AppColors.saffron,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),

        const PopupMenuDivider(height: 8),

        /// 🌐 LANGUAGE SELECTOR
        const PopupMenuItem<String>(
          value: 'language',
          child: Row(
            children: [
              Icon(Icons.language, color: Colors.amberAccent, size: 20),
              SizedBox(width: 12),
              Text(
                'Change Language',
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        /// 💬 MESSAGES & CHAT
        const PopupMenuItem<String>(
          value: 'messages',
          child: Row(
            children: [
              Icon(Icons.chat_bubble_outline, color: Colors.lightBlueAccent, size: 20),
              SizedBox(width: 12),
              Text(
                'Messages & Chat',
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        /// 🔔 NOTIFICATIONS & ALERTS
        const PopupMenuItem<String>(
          value: 'notifications',
          child: Row(
            children: [
              Icon(Icons.notifications_outlined, color: AppColors.saffron, size: 20),
              SizedBox(width: 12),
              Text(
                'Notifications & Alerts',
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        /// 📅 MY BOOKINGS
        PopupMenuItem<String>(
          value: 'bookings',
          child: Row(
            children: [
              const Icon(Icons.event_note_outlined, color: Colors.amber, size: 20),
              const SizedBox(width: 12),
              Text(
                isPandit ? 'Booked Appointments' : 'My Puja Bookings',
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        /// 💰 DAKSHINA PAYMENT HISTORY
        const PopupMenuItem<String>(
          value: 'payments',
          child: Row(
            children: [
              Icon(Icons.account_balance_wallet_outlined, color: Colors.greenAccent, size: 20),
              SizedBox(width: 12),
              Text(
                'Dakshina History',
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        /// 🕉️ VEDIC PANCHANG
        const PopupMenuItem<String>(
          value: 'panchang',
          child: Row(
            children: [
              Icon(Icons.wb_sunny_outlined, color: AppColors.gold, size: 20),
              SizedBox(width: 12),
              Text(
                'Vedic Panchang',
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        /// 📍 NEARBY PANDITS (GPS)
        const PopupMenuItem<String>(
          value: 'nearby',
          child: Row(
            children: [
              Icon(Icons.near_me_outlined, color: Colors.orangeAccent, size: 20),
              SizedBox(width: 12),
              Text(
                'Nearby Pandits (GPS)',
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        /// 📲 WHATSAPP ALERTS
        const PopupMenuItem<String>(
          value: 'whatsapp',
          child: Row(
            children: [
              Icon(Icons.chat_outlined, color: Colors.greenAccent, size: 20),
              SizedBox(width: 12),
              Text(
                'WhatsApp Alert Logs',
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        const PopupMenuDivider(height: 8),

        /// 👤 PROFILE
        PopupMenuItem<String>(
          value: 'profile',
          child: Row(
            children: [
              const Icon(Icons.person_outline, color: Colors.white70, size: 20),
              const SizedBox(width: 12),
              Text(
                isPandit ? 'Pandit Profile' : 'User Profile',
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),

        const PopupMenuDivider(height: 8),

        /// 🚪 LOG OUT
        const PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout_rounded, color: Colors.redAccent, size: 20),
              SizedBox(width: 12),
              Text(
                'Log Out',
                style: TextStyle(color: Colors.redAccent, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
