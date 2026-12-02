import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/app_notification.dart';
import '../../../models/user_role.dart';
import '../../../services/chat_service.dart';
import '../../../services/notification_service.dart';
import '../../../theme/app_theme.dart';
import '../../auth/providers/auth_providers.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  bool _isLoading = true;
  List<AppNotification> _notifications = [];

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    setState(() => _isLoading = true);
    final user = ref.read(authControllerProvider).user;
    final recipientId = user?.id ?? '2';

    final notifs = await NotificationService.getNotificationsForRecipient(recipientId);
    if (mounted) {
      setState(() {
        _notifications = notifs;
        _isLoading = false;
      });
    }
  }

  Future<void> _onNotificationTap(AppNotification notif) async {
    await NotificationService.markAsRead(notif.id);
    _loadNotifications();

    if (!mounted) return;

    if (notif.type == 'chat') {
      final chatId = notif.payload ?? 'chat_user_p1';
      final thread = ChatService.getChatThreadByChatId(chatId);

      context.push(
        AppRoutes.chatDetail,
        extra: {
          'chatId': chatId,
          'panditId': thread?.panditId ?? 'p1',
          'panditName': thread?.panditName ?? 'Pandit Yogeshbhai Jani',
          'panditPhoto': thread?.panditPhoto ?? 'assets/images/pandit1.JPG',
          'userId': thread?.userId ?? '2',
          'userName': thread?.userName ?? 'Dhrumit Jani',
          'serviceName': thread?.serviceName ?? 'Puja Service Inquiry',
        },
      );
    } else if (notif.type == 'booking') {
      final user = ref.read(authControllerProvider).user;
      final isPandit = user?.role == UserRole.pandit;
      if (isPandit) {
        context.push(AppRoutes.panditBookedAppointments);
      } else {
        context.push(AppRoutes.myBookings);
      }
    } else if (notif.type == 'payment') {
      final user = ref.read(authControllerProvider).user;
      final isPandit = user?.role == UserRole.pandit;
      if (isPandit) {
        context.push(AppRoutes.panditPaymentHistory);
      } else {
        context.push(AppRoutes.userPaymentHistory);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Notifications & Alerts'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _loadNotifications,
              tooltip: 'Refresh Notifications',
            ),
          ],
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.saffron))
            : RefreshIndicator(
                onRefresh: _loadNotifications,
                color: AppColors.saffron,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Recent Notifications (${_notifications.length})',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (_notifications.any((n) => !n.isRead))
                            TextButton.icon(
                              onPressed: () async {
                                final user = ref.read(authControllerProvider).user;
                                final isPandit = user?.role == UserRole.pandit;
                                final recipientId = user?.id ?? (isPandit ? 'p1' : '2');
                                await NotificationService.markAllAsRead(recipientId);
                                _loadNotifications();
                              },
                              icon: const Icon(Icons.done_all, size: 16, color: AppColors.saffron),
                              label: Text(
                                'Mark all as read',
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.saffron,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          else
                            Text(
                              '0 unread',
                              style: textTheme.bodySmall?.copyWith(
                                color: Colors.white54,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      if (_notifications.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: AppColors.cardDark.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.notifications_off_outlined,
                                size: 48,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No notifications yet',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Important alerts regarding your Puja bookings, Dakshina payments, and messages will appear here.',
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _notifications.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final notif = _notifications[index];
                            return _NotificationTile(
                              notification: notif,
                              onTap: () => _onNotificationTap(notif),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onTap;

  const _NotificationTile({
    required this.notification,
    required this.onTap,
  });

  IconData _getIcon() {
    switch (notification.type) {
      case 'booking':
        return Icons.calendar_month_outlined;
      case 'payment':
        return Icons.account_balance_wallet_outlined;
      case 'chat':
        return Icons.chat_bubble_outline;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color _getIconColor() {
    switch (notification.type) {
      case 'booking':
        return AppColors.saffron;
      case 'payment':
        return Colors.greenAccent;
      case 'chat':
        return Colors.lightBlueAccent;
      default:
        return AppColors.gold;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final dateStr =
        '${notification.timestamp.day}/${notification.timestamp.month}/${notification.timestamp.year} • ${notification.timestamp.hour.toString().padLeft(2, '0')}:${notification.timestamp.minute.toString().padLeft(2, '0')}';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: notification.isRead ? AppColors.cardDark : AppColors.cardDark.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: notification.isRead
                ? AppColors.border.withValues(alpha: 0.4)
                : AppColors.saffron.withValues(alpha: 0.6),
            width: notification.isRead ? 1 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _getIconColor().withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getIcon(),
                color: _getIconColor(),
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: notification.isRead ? FontWeight.w600 : FontWeight.bold,
                          ),
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.saffron,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.body,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    dateStr,
                    style: textTheme.bodySmall?.copyWith(
                      color: Colors.white38,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
