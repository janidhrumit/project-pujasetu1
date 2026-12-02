import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/booking.dart';
import '../../../models/pandit.dart';
import '../../../services/pandit_service.dart';
import '../../../theme/app_theme.dart';
import '../../user/providers/user_providers.dart';
import '../providers/pandit_providers.dart';

class PanditBookedAppointmentsScreen extends ConsumerStatefulWidget {
  const PanditBookedAppointmentsScreen({super.key});

  @override
  ConsumerState<PanditBookedAppointmentsScreen> createState() =>
      _PanditBookedAppointmentsScreenState();
}

class _PanditBookedAppointmentsScreenState
    extends ConsumerState<PanditBookedAppointmentsScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;

  /// Normalize a DateTime to midnight for map-key comparison
  DateTime _normalizeDate(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Group bookings by date (normalized to midnight)
  Map<DateTime, List<Booking>> _groupByDate(List<Booking> bookings) {
    final map = <DateTime, List<Booking>>{};
    for (final b in bookings) {
      // Skip cancelled bookings from the calendar dots
      final key = _normalizeDate(b.dateTime);
      map.putIfAbsent(key, () => []).add(b);
    }
    return map;
  }

  /// Get bookings for a specific day
  List<Booking> _getBookingsForDay(
      DateTime day, Map<DateTime, List<Booking>> grouped) {
    return grouped[_normalizeDate(day)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final bookingsAsync = ref.watch(panditBookingsProvider);
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('My Booked Appointments'),
          actions: [
            IconButton(
              icon: const Icon(Icons.calendar_month_outlined),
              tooltip: 'Choose Month & Year',
              onPressed: () => _showMonthYearPicker(context),
            ),
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                ref.invalidate(panditBookingsProvider);
              },
              tooltip: 'Refresh Appointments',
            ),
          ],
        ),
        body: bookingsAsync.when(
          data: (bookings) {
            final grouped = _groupByDate(bookings);
            final selectedBookings = _selectedDay != null
                ? _getBookingsForDay(_selectedDay!, grouped)
                : bookings;

            return Column(
              children: [
                /// ═══════════ CALENDAR SECTION ═══════════
                _buildCalendarCard(context, grouped, textTheme),

                /// ═══════════ LEGEND ═══════════
                _buildLegendRow(context),

                const SizedBox(height: 6),

                /// ═══════════ DATE HEADER ═══════════
                if (_selectedDay != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _formatSelectedDate(_selectedDay!),
                            style: textTheme.titleSmall?.copyWith(
                              color: AppColors.saffron,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (selectedBookings.isEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color:
                                      Colors.greenAccent.withValues(alpha: 0.5)),
                            ),
                            child: Text(
                              '✅ Free Day',
                              style: textTheme.bodySmall?.copyWith(
                                color: Colors.greenAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.saffron.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color:
                                      AppColors.saffron.withValues(alpha: 0.5)),
                            ),
                            child: Text(
                              '${selectedBookings.length} Puja${selectedBookings.length > 1 ? 's' : ''}',
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.saffron,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: () => setState(() => _selectedDay = null),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.close,
                                size: 16, color: AppColors.textSecondary),
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 8),

                /// ═══════════ BOOKING CARDS LIST ═══════════
                Expanded(
                  child: selectedBookings.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _selectedDay != null
                                    ? Icons.event_available_rounded
                                    : Icons.event_busy_rounded,
                                size: 56,
                                color: _selectedDay != null
                                    ? Colors.greenAccent.withValues(alpha: 0.5)
                                    : AppColors.textHint,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _selectedDay != null
                                    ? 'No pujas on this day.\nYou are free! 🙏'
                                    : 'No client bookings yet.\nYour scheduled pujas will appear here.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 4),
                          itemCount: selectedBookings.length,
                          itemBuilder: (_, index) {
                            final booking = selectedBookings[index];
                            return _PanditBookingCard(booking: booking);
                          },
                        ),
                ),
              ],
            );
          },
          loading: () =>
              const Center(child: CircularProgressIndicator.adaptive()),
          error: (e, st) => Center(
            child: Text(
              'Failed to load appointments',
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.redAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ═══════════ CALENDAR CARD WIDGET ═══════════
  Widget _buildCalendarCard(BuildContext context,
      Map<DateTime, List<Booking>> grouped, TextTheme textTheme) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.saffron.withValues(alpha: 0.25),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.saffron.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: TableCalendar<Booking>(
          firstDay: DateTime.utc(2024, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: _focusedDay,
          selectedDayPredicate: (day) =>
              _selectedDay != null && isSameDay(_selectedDay, day),
          calendarFormat: _calendarFormat,
          onFormatChanged: (format) {
            setState(() => _calendarFormat = format);
          },
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
            });
          },
          onPageChanged: (focusedDay) {
            _focusedDay = focusedDay;
          },
          onHeaderTapped: (focusedDay) => _showMonthYearPicker(context),
          eventLoader: (day) => _getBookingsForDay(day, grouped),
          startingDayOfWeek: StartingDayOfWeek.monday,

          /// ── HEADER STYLE ──
          headerStyle: HeaderStyle(
            titleCentered: true,
            formatButtonVisible: true,
            formatButtonShowsNext: false,
            titleTextStyle: const TextStyle(
              color: AppColors.gold,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
            leftChevronIcon: const Icon(Icons.chevron_left_rounded,
                color: AppColors.saffron, size: 28),
            rightChevronIcon: const Icon(Icons.chevron_right_rounded,
                color: AppColors.saffron, size: 28),
            formatButtonTextStyle: const TextStyle(
              color: AppColors.saffron,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            formatButtonDecoration: BoxDecoration(
              border: Border.all(
                  color: AppColors.saffron.withValues(alpha: 0.5), width: 1.2),
              borderRadius: BorderRadius.circular(10),
            ),
            headerPadding: const EdgeInsets.symmetric(vertical: 8),
          ),

          /// ── DAYS-OF-WEEK STYLE ──
          daysOfWeekStyle: DaysOfWeekStyle(
            weekdayStyle: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            weekendStyle: TextStyle(
              color: AppColors.saffron.withValues(alpha: 0.7),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),

          /// ── CALENDAR STYLE ──
          calendarStyle: CalendarStyle(
            outsideDaysVisible: false,
            cellMargin: const EdgeInsets.all(3),

            /// Default day
            defaultTextStyle: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),

            /// Weekend
            weekendTextStyle: TextStyle(
              color: AppColors.saffron.withValues(alpha: 0.8),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),

            /// Today
            todayDecoration: BoxDecoration(
              color: AppColors.saffron.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.saffron, width: 1.5),
            ),
            todayTextStyle: const TextStyle(
              color: AppColors.saffron,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),

            /// Selected
            selectedDecoration: BoxDecoration(
              color: AppColors.saffron,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.saffron.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            selectedTextStyle: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w800,
              fontSize: 14,
            ),

            /// Marker (dots under dates with bookings)
            markersMaxCount: 3,
            markerSize: 6,
            markersAlignment: Alignment.bottomCenter,
            markerMargin: const EdgeInsets.symmetric(horizontal: 1.2),
          ),

          /// ── CUSTOM MARKER BUILDER & HEADER TITLE ──
          calendarBuilders: CalendarBuilders<Booking>(
            headerTitleBuilder: (context, day) {
              const months = [
                'January',
                'February',
                'March',
                'April',
                'May',
                'June',
                'July',
                'August',
                'September',
                'October',
                'November',
                'December'
              ];
              return InkWell(
                onTap: () => _showMonthYearPicker(context),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.saffron.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.saffron.withValues(alpha: 0.35),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          '${months[day.month - 1]} ${day.year}',
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_drop_down_rounded,
                        color: AppColors.saffron,
                        size: 22,
                      ),
                    ],
                  ),
                ),
              );
            },
            markerBuilder: (context, day, events) {
              if (events.isEmpty) return null;

              return Positioned(
                bottom: 3,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: events.take(3).map((booking) {
                    Color dotColor;
                    switch (booking.status) {
                      case BookingStatus.confirmed:
                        dotColor = Colors.greenAccent;
                        break;
                      case BookingStatus.pending:
                        dotColor = Colors.orangeAccent;
                        break;
                      case BookingStatus.cancelled:
                        dotColor = Colors.redAccent;
                        break;
                      case BookingStatus.transferred:
                        dotColor = Colors.purpleAccent;
                        break;
                    }
                    return Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: dotColor.withValues(alpha: 0.6),
                            blurRadius: 3,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// ═══════════ MONTH & YEAR PICKER MODAL ═══════════
  Future<void> _showMonthYearPicker(BuildContext context) async {
    int tempYear = _focusedDay.year;
    final tempMonth = _focusedDay.month;

    const monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    await showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardDark,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.saffron, width: 1),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Modal Handle
                    Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  // Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_month,
                                color: AppColors.gold, size: 20),
                            const SizedBox(width: 8),
                            const Flexible(
                              child: Text(
                                'Choose Month & Year',
                                style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close,
                            color: AppColors.textSecondary, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Year Navigation Selector (< 2026 >)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.saffron.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left_rounded,
                              color: AppColors.saffron, size: 28),
                          onPressed: tempYear > 2024
                              ? () => setModalState(() => tempYear--)
                              : null,
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.event,
                                color: AppColors.gold, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              '$tempYear',
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.chevron_right_rounded,
                              color: AppColors.saffron, size: 28),
                          onPressed: tempYear < 2030
                              ? () => setModalState(() => tempYear++)
                              : null,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Month Grid (4 columns x 3 rows)
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.8,
                    ),
                    itemCount: 12,
                    itemBuilder: (context, index) {
                      final monthIndex = index + 1;
                      final isSelected = (tempMonth == monthIndex &&
                          tempYear == _focusedDay.year);
                      final isCurrentMonth =
                          (monthIndex == DateTime.now().month &&
                              tempYear == DateTime.now().year);

                      return InkWell(
                        onTap: () {
                          setState(() {
                            _focusedDay = DateTime(tempYear, monthIndex, 1);
                            _selectedDay = null; // reset filter to view month
                          });
                          Navigator.pop(context);
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.saffron
                                : isCurrentMonth
                                    ? AppColors.saffron.withValues(alpha: 0.2)
                                    : Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.gold
                                  : isCurrentMonth
                                      ? AppColors.saffron
                                      : Colors.white.withValues(alpha: 0.12),
                              width: isSelected ? 1.8 : 1,
                            ),
                          ),
                          child: Text(
                            monthNames[index].substring(0, 3),
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.black
                                  : AppColors.textPrimary,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),

                  // Jump to Current Month Button
                  SizedBox(
                    width: double.infinity,
                    child: TextButton.icon(
                      icon: const Icon(Icons.today_rounded,
                          color: AppColors.saffron, size: 18),
                      label: const Text(
                        'Jump to Current Month',
                        style: TextStyle(
                            color: AppColors.saffron,
                            fontWeight: FontWeight.w600),
                      ),
                      onPressed: () {
                        final now = DateTime.now();
                        setState(() {
                          _focusedDay = now;
                          _selectedDay = now;
                        });
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

  /// ═══════════ LEGEND ROW ═══════════
  Widget _buildLegendRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 14,
        runSpacing: 6,
        children: [
          _legendDot(Colors.greenAccent, 'Confirmed'),
          _legendDot(Colors.orangeAccent, 'Pending'),
          _legendDot(Colors.redAccent, 'Cancelled'),
          _legendDot(Colors.purpleAccent, 'Transferred'),
        ],
      ),
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.5),
                blurRadius: 3,
              ),
            ],
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  /// ═══════════ FORMAT DATE ═══════════
  String _formatSelectedDate(DateTime date) {
    const months = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    const weekdays = [
      '', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday',
      'Saturday', 'Sunday'
    ];
    final today = DateTime.now();
    final isToday = date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;
    final tomorrow = today.add(const Duration(days: 1));
    final isTomorrow = date.year == tomorrow.year &&
        date.month == tomorrow.month &&
        date.day == tomorrow.day;

    String prefix = weekdays[date.weekday];
    if (isToday) prefix = 'Today';
    if (isTomorrow) prefix = 'Tomorrow';

    return '$prefix, ${date.day} ${months[date.month]} ${date.year}';
  }
}

/// ═══════════════════════════════════════════════════════════
/// PANDIT BOOKING CARD (unchanged logic, kept as-is)
/// ═══════════════════════════════════════════════════════════
class _PanditBookingCard extends ConsumerWidget {
  final Booking booking;

  const _PanditBookingCard({required this.booking});

  Future<void> _openGoogleMaps() async {
    final Uri googleMapsUrl;
    if (booking.latitude != null &&
        booking.longitude != null &&
        (booking.latitude != 0.0 || booking.longitude != 0.0)) {
      googleMapsUrl = Uri.parse(
          'https://www.google.com/maps/search/?api=1&query=${booking.latitude},${booking.longitude}');
    } else {
      googleMapsUrl = Uri.parse(
          'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(booking.address)}');
    }

    try {
      if (await canLaunchUrl(googleMapsUrl)) {
        await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(googleMapsUrl, mode: LaunchMode.platformDefault);
      }
    } catch (_) {
      await launchUrl(googleMapsUrl, mode: LaunchMode.platformDefault);
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  Future<void> _openWhatsApp(String phoneNumber) async {
    final String cleanPhone = phoneNumber.replaceAll(RegExp(r'\D'), '');
    final Uri launchUri = Uri.parse('https://wa.me/$cleanPhone');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(launchUri, mode: LaunchMode.platformDefault);
    }
  }

  void _showSamagriModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF1E1E2E),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardDark.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: AppColors.saffron.withValues(alpha: 0.4),
                      width: 1.2),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.inventory_2_outlined,
                        color: AppColors.saffron, size: 26),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Puja Samagri Arrangement',
                            style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            booking.samagriBy ??
                                'Yajman will bring Puja Samagri',
                            style: const TextStyle(
                                color: AppColors.saffron,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(ctx),
                icon: const Icon(Icons.close, size: 16),
                label: const Text('Close'),
              ),
            ],
          ),
        ),
        );
      },
    );
  }

  void _showTransferDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => _TransferDialogContent(booking: booking),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    Color statusColor;
    String statusText;
    if (booking.status == BookingStatus.confirmed) {
      statusColor = Colors.greenAccent;
      statusText = 'Confirmed';
    } else if (booking.status == BookingStatus.cancelled) {
      statusColor = Colors.redAccent;
      statusText = 'Request Cancelled';
    } else if (booking.status == BookingStatus.transferred ||
        booking.isTransferred) {
      statusColor = Colors.purpleAccent;
      statusText = '🔄 Transferred';
    } else {
      statusColor = Colors.orangeAccent;
      statusText = 'Request Pending';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: (booking.isTransferred
                  ? Colors.purpleAccent
                  : AppColors.saffron)
              .withValues(alpha: 0.3),
          width: booking.isTransferred ? 1.5 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  booking.service,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.saffron,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                  border:
                      Border.all(color: statusColor.withValues(alpha: 0.5)),
                ),
                child: Text(
                  statusText,
                  style: textTheme.bodySmall?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Client: ${booking.client.name}',
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${booking.dateTime.day}/${booking.dateTime.month}/${booking.dateTime.year} '
            '• ${booking.dateTime.hour.toString().padLeft(2, '0')}:${booking.dateTime.minute.toString().padLeft(2, '0')}',
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Client Phone: ${booking.clientPhone}',
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),

          // 📍 TAPPABLE ADDRESS LINE
          InkWell(
            onTap: _openGoogleMaps,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on,
                      size: 16, color: AppColors.saffron),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(
                            text: 'Address: ',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white70),
                          ),
                          TextSpan(
                            text: booking.address,
                            style: const TextStyle(
                              color: AppColors.saffron,
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      style: textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (booking.isTransferred) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.purple.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: Colors.purpleAccent.withValues(alpha: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🔄 Transferred Booking from ${booking.originalPandit?.name ?? 'Pandit Ji'}',
                    style: const TextStyle(
                        color: Colors.purpleAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 12),
                  ),
                  if (booking.transferReason != null &&
                      booking.transferReason!.isNotEmpty)
                    Text(
                      'Reason: "${booking.transferReason}"',
                      style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          fontStyle: FontStyle.italic),
                    ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 10),

          // 🗺️ Action Buttons: Call, WhatsApp, Google Maps, Samagri, Transfer
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => _makePhoneCall(booking.clientPhone),
                icon: const Icon(Icons.call,
                    size: 15, color: Colors.blueAccent),
                label: const Text(
                  'Call Client',
                  style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  side:
                      const BorderSide(color: Colors.blueAccent, width: 1.2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Colors.blueAccent.withValues(alpha: 0.1),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _openWhatsApp(booking.clientPhone),
                icon:
                    const Icon(Icons.chat, size: 15, color: Colors.green),
                label: const Text(
                  'WhatsApp',
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.green, width: 1.2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Colors.green.withValues(alpha: 0.1),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              OutlinedButton.icon(
                onPressed: _openGoogleMaps,
                icon: const Icon(Icons.map_outlined,
                    size: 15, color: AppColors.saffron),
                label: const Text(
                  'Maps',
                  style: TextStyle(
                      color: AppColors.saffron,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  side:
                      const BorderSide(color: AppColors.saffron, width: 1.2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  backgroundColor: AppColors.saffron.withValues(alpha: 0.1),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _showSamagriModal(context),
                icon: const Icon(Icons.inventory_2_outlined,
                    size: 15, color: Colors.amberAccent),
                label: const Text(
                  'Samagri',
                  style: TextStyle(
                      color: Colors.amberAccent,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                      color: Colors.amberAccent, width: 1.2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Colors.amber.withValues(alpha: 0.1),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              if (booking.status != BookingStatus.cancelled) ...[
                OutlinedButton.icon(
                  onPressed: () => _showTransferDialog(context, ref),
                  icon: const Icon(Icons.swap_horiz,
                      size: 15, color: Colors.purpleAccent),
                  label: const Text(
                    'Transfer',
                    style: TextStyle(
                        color: Colors.purpleAccent,
                        fontSize: 11,
                        fontWeight: FontWeight.bold),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                        color: Colors.purpleAccent, width: 1.2),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    backgroundColor: Colors.purple.withValues(alpha: 0.1),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ],
          ),

          if (booking.messageForPandit != null) ...[
            const SizedBox(height: 8),
            Text(
              'Message: ${booking.messageForPandit}',
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 12),

          /// ⚡ PANDIT ACTIONS & STATUS BADGES
          if (booking.status == BookingStatus.pending) ...[
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      final service = ref.read(bookingServiceProvider);
                      await service.updateBookingStatus(
                          booking.id, BookingStatus.confirmed);
                      ref.invalidate(panditBookingsProvider);
                      ref.invalidate(userBookingsProvider);
                      ref.invalidate(allBookingsProvider);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('✅ Booking Request Accepted!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    icon:
                        const Icon(Icons.check_circle_outline, size: 18),
                    label: const Text('Accept Request',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 12)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final service = ref.read(bookingServiceProvider);
                      await service.updateBookingStatus(
                          booking.id, BookingStatus.cancelled);
                      ref.invalidate(panditBookingsProvider);
                      ref.invalidate(userBookingsProvider);
                      ref.invalidate(allBookingsProvider);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text('🔴 Booking Request Cancelled.'),
                            backgroundColor: Colors.redAccent,
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.cancel_outlined,
                        size: 18, color: Colors.redAccent),
                    label: const Text('Decline Request',
                        style: TextStyle(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 12)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                          color: Colors.redAccent, width: 1.2),
                      backgroundColor:
                          Colors.redAccent.withValues(alpha: 0.1),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: statusColor.withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  statusText,
                  style: textTheme.bodySmall?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// ═══════════════════════════════════════════════════════════
/// TRANSFER DIALOG (unchanged)
/// ═══════════════════════════════════════════════════════════
class _TransferDialogContent extends ConsumerStatefulWidget {
  final Booking booking;

  const _TransferDialogContent({required this.booking});

  @override
  ConsumerState<_TransferDialogContent> createState() =>
      _TransferDialogContentState();
}

class _TransferDialogContentState
    extends ConsumerState<_TransferDialogContent> {
  Pandit? _selectedPandit;
  final _reasonController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _submitTransfer() async {
    if (_selectedPandit == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please select a Pandit to transfer to')),
      );
      return;
    }
    if (_reasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please enter reason for transfer')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final service = ref.read(bookingServiceProvider);
      await service.transferBooking(
        bookingId: widget.booking.id,
        newPandit: _selectedPandit!,
        reason: _reasonController.text.trim(),
      );

      ref.invalidate(panditBookingsProvider);
      ref.invalidate(userBookingsProvider);
      ref.invalidate(allBookingsProvider);

      if (!mounted) return;

      Navigator.of(context).pop();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.purple,
          duration: const Duration(seconds: 4),
          content: Text(
            '🔄 Booking successfully transferred to ${_selectedPandit!.name}!',
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.redAccent,
            content: Text('Failed to transfer booking: $e'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final panditsAsync = ref.watch(panditListProvider);

    final availablePandits = panditsAsync.when(
      data: (list) =>
          list.where((p) => p.id != widget.booking.pandit.id).toList(),
      error: (_, __) => PanditService.defaultPandits
          .where((p) => p.id != widget.booking.pandit.id)
          .toList(),
      loading: () => PanditService.defaultPandits
          .where((p) => p.id != widget.booking.pandit.id)
          .toList(),
    );

    if (_selectedPandit == null && availablePandits.isNotEmpty) {
      _selectedPandit = availablePandits.first;
    }

    return AlertDialog(
      backgroundColor: AppColors.cardDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
            color: Colors.purpleAccent.withValues(alpha: 0.5), width: 1.5),
      ),
      title: const Row(
        children: [
          Icon(Icons.swap_horiz_rounded, color: Colors.purpleAccent),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Busy? Transfer Booking',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Transfer ${widget.booking.service} request to another available Pandit:',
              style:
                  const TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 14),
            const Text(
              'Select Replacement Pandit:',
              style: TextStyle(
                  color: AppColors.saffron,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.5),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: Colors.purpleAccent.withValues(alpha: 0.4)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<Pandit>(
                  value: _selectedPandit,
                  isExpanded: true,
                  dropdownColor: AppColors.cardDark,
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: Colors.purpleAccent),
                  items: availablePandits.map((pandit) {
                    return DropdownMenuItem<Pandit>(
                      value: pandit,
                      child: Text(
                        '${pandit.name} (${pandit.services.isNotEmpty ? pandit.services.first : 'Vedic Pandit'})',
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _selectedPandit = val);
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Reason for Transfer (Visible to Client):',
              style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.5),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _reasonController,
              maxLines: 2,
              style:
                  const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText:
                    'e.g. Busy with prior Griha Pravesh ritual / Health reason',
                hintStyle: const TextStyle(
                    color: Colors.white38, fontSize: 12),
                filled: true,
                fillColor: Colors.black26,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed:
              _isSubmitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel',
              style: TextStyle(color: Colors.white70)),
        ),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purpleAccent,
            foregroundColor: Colors.white,
          ),
          onPressed: _isSubmitting ? null : _submitTransfer,
          icon: _isSubmitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2))
              : const Icon(Icons.swap_horiz, size: 18),
          label: Text(
              _isSubmitting ? 'Transferring...' : 'Transfer Booking'),
        ),
      ],
    );
  }
}
