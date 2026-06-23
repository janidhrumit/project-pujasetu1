import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../theme/app_theme.dart';
import '../../auth/providers/auth_providers.dart';
import '../providers/pandit_providers.dart';

class PanditDashboardScreen extends ConsumerWidget {
  const PanditDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    final bookingsAsync = ref.watch(panditBookingsProvider);
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Pandit Dashboard'),
          actions: [
            IconButton(
              icon: const Icon(Icons.person_outline),
              onPressed: () => context.push(AppRoutes.panditProfile),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Namaste ${user?.name ?? 'Pandit Ji'} 🙏',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Here is a quick overview of your bookings.',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              bookingsAsync.when(
                data: (bookings) {
                  final today = DateTime.now();
                  final todays = bookings.where((b) =>
                      b.dateTime.year == today.year &&
                      b.dateTime.month == today.month &&
                      b.dateTime.day == today.day);
                  final upcoming = bookings.where(
                      (b) => b.dateTime.isAfter(today)); // inclusive later

                  return Column(
                    children: [
                      Row(
                        children: [
                          _SummaryCard(
                            title: 'Today\'s Bookings',
                            value: todays.length.toString(),
                            icon: Icons.wb_sunny_outlined,
                            color: AppColors.saffron,
                          ),
                          const SizedBox(width: 12),
                          _SummaryCard(
                            title: 'Upcoming',
                            value: upcoming.length.toString(),
                            icon: Icons.calendar_month_outlined,
                            color: AppColors.gold,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _SummaryCard(
                        title: 'Messages',
                        value: bookings
                            .where((b) => b.messageForPandit != null)
                            .length
                            .toString(),
                        icon: Icons.chat_bubble_outline,
                        color: Colors.lightBlueAccent,
                      ),
                    ],
                  );
                },
                loading: () => const Center(
                  child: CircularProgressIndicator.adaptive(),
                ),
                error: (e, st) => Text(
                  'Failed to load bookings',
                  style:
                      textTheme.bodyMedium?.copyWith(color: Colors.redAccent),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Quick Actions',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _QuickActionChip(
                    icon: Icons.schedule_outlined,
                    label: 'My Availability',
                    onTap: () => context.push(AppRoutes.panditAvailability),
                  ),
                  const SizedBox(width: 12),
                  _QuickActionChip(
                    icon: Icons.event_note_outlined,
                    label: 'Booked Appointments',
                    onTap: () => context.push(AppRoutes.panditBookedAppointments),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _QuickActionChip(
                icon: Icons.admin_panel_settings_outlined,
                label: 'Admin Panel (Demo)',
                onTap: () => context.push(AppRoutes.adminPanel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardDark.withOpacity(0.95),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.cardDark.withOpacity(0.95),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: AppColors.saffron,
                size: 20,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
