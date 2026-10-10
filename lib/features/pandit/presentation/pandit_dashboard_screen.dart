import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../core/widgets/daily_panchang_card.dart';
import '../../../core/widgets/left_app_bar_menu.dart';
import '../../../core/widgets/profile_header_button.dart';
import '../../../core/localization/app_translations.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../models/booking.dart';
import '../../../theme/app_theme.dart';
import '../providers/pandit_providers.dart';
import '../providers/pandit_address_provider.dart';

class PanditDashboardScreen extends ConsumerWidget {
  const PanditDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingsAsync = ref.watch(panditBookingsProvider);
    final address = ref.watch(panditAddressProvider);
    final textTheme = Theme.of(context).textTheme;

    final currentLang = ref.watch(localeProvider);

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: const Padding(
            padding: EdgeInsets.only(left: 8),
            child: LeftAppBarMenu(isPandit: true),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 36,
                width: 36,
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/app_logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  AppTranslations.getText('panditDashboard', currentLang),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          actions: const [
            ProfileHeaderButton(),
            SizedBox(width: 4),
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

            final pendingRequests = bookings.where((b) => b.status == BookingStatus.pending);

            final todays = bookings.where((b) =>
            b.status != BookingStatus.cancelled &&
            b.dateTime.year == today.year &&
                b.dateTime.month == today.month &&
                b.dateTime.day == today.day);

            final upcoming =
            bookings.where((b) => b.status == BookingStatus.confirmed && b.dateTime.isAfter(today));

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
                      color: AppColors.textPrimary,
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

                  const DailyPanchangCard(),

                  const SizedBox(height: 20),

                  /// SUMMARY
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryCard(
                          title: "Pending Requests",
                          value: pendingRequests.length.toString(),
                          icon: Icons.hourglass_top_rounded,
                          color: Colors.orangeAccent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SummaryCard(
                          title: "Today's Bookings",
                          value: todays.length.toString(),
                          icon: Icons.wb_sunny_outlined,
                          color: AppColors.saffron,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _SummaryCard(
                          title: "Upcoming",
                          value: upcoming.length.toString(),
                          icon: Icons.calendar_month_outlined,
                          color: AppColors.gold,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SummaryCard(
                          title: "Messages",
                          value: messages.length.toString(),
                          icon: Icons.chat_bubble_outline,
                          color: Colors.lightBlueAccent,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// ADDRESS
                  Text(
                    'My Address',
                    style: textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600
                        ,color: Colors.white),
                  ),

                  const SizedBox(height: 12),

                  _PanditAddressCard(
                    addressLine: address.addressLine,
                    city: address.city,
                    state: address.state,
                    onTap: () => context.push(AppRoutes.editPanditAddress),
                  ),

                  const SizedBox(height: 24),

                  /// QUICK ACTIONS
                  Text(
                    'Quick Actions',
                    style: textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600
                        ,color: Colors.white),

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

                  Row(
                    children: [
                      Expanded(
                        child: _QuickActionChip(
                          icon: Icons.calendar_month_rounded,
                          label: '📅 My Calendar',
                          onTap: () => context.push(AppRoutes.panditBookedAppointments),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _QuickActionChip(
                          icon: Icons.payments_outlined,
                          label: 'Dakshina History',
                          onTap: () => context.push(AppRoutes.panditPaymentHistory),
                        ),
                      ),
                    ],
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
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border.withValues(alpha: 0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.saffron.withValues(alpha: 0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left accent strip
          Container(
            width: 4,
            height: 48,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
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
  final VoidCallback onTap;

  const _PanditAddressCard({
    required this.addressLine,
    required this.city,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.border.withValues(alpha: 0.5),
            width: 1,
          ),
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
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    addressLine,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$city, $state',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.edit_outlined, color: AppColors.saffron, size: 20),
          ],
        ),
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
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.muted.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.border.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.secondary, size: 20),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


