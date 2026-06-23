import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../theme/app_theme.dart';
import '../providers/pandit_providers.dart';

class PanditDashboardScreen extends ConsumerWidget {
  const PanditDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
        body: bookingsAsync.when(
          loading: () =>
          const Center(child: CircularProgressIndicator()),

          error: (e, _) => Center(
            child: Text(
              "Failed to load bookings",
              style:
              textTheme.bodyMedium?.copyWith(color: Colors.redAccent),
            ),
          ),

          data: (bookings) {
            final today = DateTime.now();

            final todays = bookings.where((b) =>
            b.dateTime.year == today.year &&
                b.dateTime.month == today.month &&
                b.dateTime.day == today.day);

            final upcoming =
            bookings.where((b) => b.dateTime.isAfter(today));

            final messages =
            bookings.where((b) => b.messageForPandit != null);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// GREETING
                  const Text(
                    "Namaste Pandit Ji 🙏",
                    style: TextStyle(
                      fontSize: 20,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  Text(
                    'Here is a quick overview of your bookings.',
                    style: textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textSecondary),
                  ),

                  const SizedBox(height: 20),

                  /// SUMMARY
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryCard(
                          title: "Today's Bookings",
                          value: todays.length.toString(),
                          icon: Icons.wb_sunny_outlined,
                          color: AppColors.saffron,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SummaryCard(
                          title: "Upcoming",
                          value: upcoming.length.toString(),
                          icon: Icons.calendar_month_outlined,
                          color: AppColors.gold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  _SummaryCard(
                    title: "Messages",
                    value: messages.length.toString(),
                    icon: Icons.chat_bubble_outline,
                    color: Colors.lightBlueAccent,
                  ),

                  const SizedBox(height: 24),

                  /// ADDRESS
                  Text(
                    'My Address',
                    style: textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 12),

                  const _PanditAddressCard(
                    addressLine:
                    'Shri Ram Nagar, Near Hanuman Mandir',
                    city: 'Ujjain',
                    state: 'Madhya Pradesh',
                  ),

                  const SizedBox(height: 24),

                  /// QUICK ACTIONS
                  Text(
                    'Quick Actions',
                    style: textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _QuickActionChip(
                          icon: Icons.schedule_outlined,
                          label: 'My Availability',
                          onTap: () => context
                              .push(AppRoutes.panditAvailability),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _QuickActionChip(
                          icon: Icons.event_note_outlined,
                          label: 'Booked Appointments',
                          onTap: () => context.push(
                              AppRoutes.panditBookedAppointments),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  _QuickActionChip(
                    icon:
                    Icons.admin_panel_settings_outlined,
                    label: 'Admin Panel (Demo)',
                    onTap: () =>
                        context.push(AppRoutes.adminPanel),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// ================= SUMMARY CARD =================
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

    return Container(
      width: double.infinity,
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
            style: textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: textTheme.bodySmall
                ?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// ================= ADDRESS CARD =================
class _PanditAddressCard extends StatelessWidget {
  final String addressLine;
  final String city;
  final String state;

  const _PanditAddressCard({
    required this.addressLine,
    required this.city,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withOpacity(0.95),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on_outlined,
              color: AppColors.saffron),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Address',
                  style: textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Text(addressLine),
                Text(
                  '$city, $state',
                  style: textTheme.bodySmall
                      ?.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ================= QUICK ACTION =================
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardDark.withOpacity(0.95),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.saffron, size: 20),
            const SizedBox(width: 6),
            Flexible(child: Text(label)),
          ],
        ),
      ),
    );
  }
}


