import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/booking.dart';
import '../../../theme/app_theme.dart';
import '../providers/pandit_providers.dart';

class PanditAvailabilityScreen extends ConsumerStatefulWidget {
  const PanditAvailabilityScreen({super.key});

  @override
  ConsumerState<PanditAvailabilityScreen> createState() =>
      _PanditAvailabilityScreenState();
}

class _PanditAvailabilityScreenState
    extends ConsumerState<PanditAvailabilityScreen> {
  DateTime _selectedDate = DateTime.now();

  // General time slot templates
  final List<String> _timeSlots = const [
    '08:00 AM - 10:00 AM',
    '10:00 AM - 12:00 PM',
    '12:00 PM - 02:00 PM',
    '04:00 PM - 06:00 PM',
    '06:00 PM - 08:00 PM',
  ];

  // Custom manual block state for free slots
  final Map<String, bool> _manualAvailability = {};

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  bool _isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bookingsAsync = ref.watch(panditBookingsProvider);

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('My Availability & Bookings'),
          centerTitle: true,
        ),
        body: bookingsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator.adaptive()),
          error: (e, st) => Center(
            child: Text(
              'Failed to load booking schedule',
              style: textTheme.bodyMedium?.copyWith(color: Colors.redAccent),
            ),
          ),
          data: (allBookings) {
            // Filter Yajman bookings for the selected date
            final dateBookings = allBookings
                .where((b) => _isSameDay(b.dateTime, _selectedDate))
                .toList();

            final hasBookings = dateBookings.isNotEmpty;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 📅 Date Selector Card
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.cardDark.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: hasBookings
                            ? Colors.redAccent.withValues(alpha: 0.5)
                            : AppColors.saffron.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_month,
                                color: hasBookings ? Colors.redAccent : AppColors.saffron,
                                size: 22,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Date: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      hasBookings
                                          ? '🔴 ${dateBookings.length} Yajman Booking(s) on this date'
                                          : '🟢 Available / Free for Bookings',
                                      style: TextStyle(
                                        color: hasBookings ? Colors.redAccent : Colors.greenAccent,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: _pickDate,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: hasBookings ? Colors.redAccent : AppColors.saffron,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: Text(
                            'Change Date',
                            style: TextStyle(
                              color: hasBookings ? Colors.redAccent : AppColors.saffron,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔴 Section 1: Yajman Booked Appointments List
                  Row(
                    children: [
                      const Icon(Icons.bookmark_added, color: Colors.redAccent, size: 20),
                      const SizedBox(width: 6),
                      Text(
                        'Yajman Booked Slots (${dateBookings.length})',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  if (dateBookings.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.3)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check_circle_outline, color: Colors.greenAccent, size: 20),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'No Yajman bookings on this date. You are 100% available!',
                              style: TextStyle(color: Colors.greenAccent, fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...dateBookings.map((booking) => _buildBookedYajmanCard(booking)),

                  const SizedBox(height: 24),

                  // ⚙️ Section 2: General Time Slots & Operating Hours
                  const Row(
                    children: [
                      Icon(Icons.schedule, color: AppColors.saffron, size: 20),
                      SizedBox(width: 6),
                      Text(
                        'Time Slot Availability Schedule',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  ..._timeSlots.map((timeRange) {
                    // Check if this time slot overlaps with any Yajman booking on selected date
                    final isBookedByYajman = dateBookings.any((b) {
                      final bookingHour = b.dateTime.hour;
                      // Simple check matching slot hours
                      if (timeRange.contains('08:00 AM') && bookingHour >= 8 && bookingHour < 10) return true;
                      if (timeRange.contains('10:00 AM') && bookingHour >= 10 && bookingHour < 12) return true;
                      if (timeRange.contains('12:00 PM') && bookingHour >= 12 && bookingHour < 14) return true;
                      if (timeRange.contains('04:00 PM') && bookingHour >= 16 && bookingHour < 18) return true;
                      if (timeRange.contains('06:00 PM') && bookingHour >= 18 && bookingHour < 20) return true;
                      return false;
                    });

                    final key = '${_selectedDate.year}-${_selectedDate.month}-${_selectedDate.day}_$timeRange';
                    final isManuallyAvailable = _manualAvailability[key] ?? true;
                    final effectiveAvailable = !isBookedByYajman && isManuallyAvailable;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: isBookedByYajman
                            ? Colors.redAccent.withValues(alpha: 0.12)
                            : AppColors.cardDark.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isBookedByYajman
                              ? Colors.redAccent.withValues(alpha: 0.4)
                              : (effectiveAvailable
                                  ? AppColors.saffron.withValues(alpha: 0.3)
                                  : Colors.white12),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        timeRange,
                                        style: TextStyle(
                                          color: isBookedByYajman ? Colors.redAccent : Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: isBookedByYajman
                                            ? Colors.redAccent.withValues(alpha: 0.2)
                                            : (effectiveAvailable
                                                ? Colors.greenAccent.withValues(alpha: 0.2)
                                                : Colors.white10),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        isBookedByYajman
                                            ? '🔴 BOOKED BY YAJMAN'
                                            : (effectiveAvailable ? '🟢 FREE' : '⚪ OFF'),
                                        style: TextStyle(
                                          color: isBookedByYajman
                                              ? Colors.redAccent
                                              : (effectiveAvailable ? Colors.greenAccent : Colors.white54),
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  isBookedByYajman
                                      ? 'Reserved by Yajman for Puja ceremony'
                                      : (effectiveAvailable
                                          ? 'Available for new client appointments'
                                          : 'Marked unavailable by you'),
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 11.5,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          if (isBookedByYajman)
                            const Icon(Icons.lock, color: Colors.redAccent, size: 20)
                          else
                            Switch(
                              value: effectiveAvailable,
                              activeTrackColor: AppColors.saffron,
                              onChanged: (val) {
                                setState(() {
                                  _manualAvailability[key] = val;
                                });
                              },
                            ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBookedYajmanCard(Booking booking) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.redAccent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.redAccent.withValues(alpha: 0.5), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '🪔 ${booking.service}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.redAccent.withValues(alpha: 0.5)),
                ),
                child: const Text(
                  '🔴 OCCUPIED / BOOKED',
                  style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '⏰ Time: ${booking.dateTime.hour.toString().padLeft(2, '0')}:${booking.dateTime.minute.toString().padLeft(2, '0')}',
            style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            '👤 Yajman: ${booking.client.name} • 📞 ${booking.clientPhone}',
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            '📍 Address: ${booking.address}',
            style: const TextStyle(color: AppColors.saffron, fontSize: 12),
          ),
          if (booking.samagriBy != null) ...[
            const SizedBox(height: 4),
            Text(
              '📦 Samagri: ${booking.samagriBy}',
              style: const TextStyle(color: Colors.amberAccent, fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ],
      ),
    );
  }
}



