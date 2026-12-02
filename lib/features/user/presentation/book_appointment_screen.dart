import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/booking.dart';
import '../../../models/pandit.dart';
import '../../../theme/app_theme.dart';
import '../../auth/providers/auth_providers.dart';
import '../providers/user_providers.dart';

import '../../../core/widgets/google_map_address_picker.dart';
import '../../../core/widgets/puja_samagri_radio_widget.dart';

class BookAppointmentScreen extends ConsumerStatefulWidget {
  final Pandit pandit;

  const BookAppointmentScreen({super.key, required this.pandit});

  @override
  ConsumerState<BookAppointmentScreen> createState() =>
      _BookAppointmentScreenState();
}

class _BookAppointmentScreenState
    extends ConsumerState<BookAppointmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final GlobalKey<GoogleMapAddressPickerState> _mapPickerKey =
      GlobalKey<GoogleMapAddressPickerState>();

  String? _selectedService;
  DateTime? _selectedDateTime;
  String _samagriBy = 'Yajman will bring Puja Samagri';
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  final _customPujaController = TextEditingController();
  bool _isSubmitting = false;

  List<Booking> _panditBookings = [];

  List<Booking> get _activeBookings {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    return _panditBookings.where((b) {
      // 1. Exclude cancelled bookings
      if (b.status == BookingStatus.cancelled) return false;

      // 2. Exclude if transferred away to another pandit
      if (b.pandit.id != widget.pandit.id) return false;

      // 3. Exclude completed / past dates
      final bookingDay = DateTime(b.dateTime.year, b.dateTime.month, b.dateTime.day);
      if (bookingDay.isBefore(todayStart)) return false;

      // 4. If booking date is today, exclude if scheduled puja time is already completed
      if (bookingDay.isAtSameMomentAs(todayStart) && b.dateTime.isBefore(now)) {
        return false;
      }

      return true;
    }).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  void initState() {
    super.initState();
    _fetchPanditBookings();
  }

  Future<void> _fetchPanditBookings() async {
    try {
      final bookingService = ref.read(bookingServiceProvider);
      final bookings = await bookingService.getBookingsForPandit(widget.pandit.id);
      if (mounted) {
        setState(() {
          _panditBookings = bookings;
        });
      }
    } catch (_) {}
  }

  Booking? _getConflictForDate(DateTime dt) {
    for (final b in _activeBookings) {
      if (b.dateTime.year == dt.year &&
          b.dateTime.month == dt.month &&
          b.dateTime.day == dt.day) {
        return b;
      }
    }
    return null;
  }

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    _customPujaController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
      initialDate: now,
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null) return;

    final chosenDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    if (chosenDateTime.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text('🔴 Please select an upcoming date and time.'),
        ),
      );
      return;
    }

    setState(() {
      _selectedDateTime = chosenDateTime;
    });

    final conflict = _getConflictForDate(chosenDateTime);
    if (conflict != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          duration: const Duration(seconds: 4),
          content: Text(
            '🔴 WARNING: Pandit ${widget.pandit.name} is ALREADY BOOKED on ${chosenDateTime.day}/${chosenDateTime.month}/${chosenDateTime.year} for "${conflict.service}". Please choose another date.',
          ),
        ),
      );
    }
  }

  Future<void> _submitBooking() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedService == null || _selectedDateTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select service and date/time')),
      );
      return;
    }

    if (_selectedDateTime!.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text('🔴 Cannot book for a past date or time. Please select an upcoming date and time.'),
        ),
      );
      return;
    }

    // 🔴 Validation: Block booking if Pandit is already booked on this date!
    final conflict = _getConflictForDate(_selectedDateTime!);
    if (conflict != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          duration: const Duration(seconds: 5),
          content: Text(
            '🔴 Cannot Book! Pandit ${widget.pandit.name} is ALREADY BOOKED on ${_selectedDateTime!.day}/${_selectedDateTime!.month}/${_selectedDateTime!.year} (${conflict.service}). Please select a different date.',
          ),
        ),
      );
      return;
    }

    final user = ref.read(authControllerProvider).user;
    if (user == null) return;

    setState(() => _isSubmitting = true);

    final double lat = _mapPickerKey.currentState?.latitude ?? 21.7645;
    final double lng = _mapPickerKey.currentState?.longitude ?? 72.1519;

    final bookingService = ref.read(bookingServiceProvider);
    final String finalService = (_selectedService == 'Other Puja (Custom Ritual)' && _customPujaController.text.trim().isNotEmpty)
        ? 'Other: ${_customPujaController.text.trim()}'
        : _selectedService!;

    final Booking booking = await bookingService.createBooking(
      pandit: widget.pandit,
      client: user,
      service: finalService,
      dateTime: _selectedDateTime!,
      address: _addressController.text.trim(),
      latitude: lat,
      longitude: lng,
      clientPhone: _phoneController.text.trim(),
      messageForPandit: _messageController.text.trim().isEmpty
          ? null
          : _messageController.text.trim(),
      samagriBy: _samagriBy,
    );

    if (!mounted) return;

    setState(() => _isSubmitting = false);

    context.push(
      AppRoutes.bookingConfirmation,
      extra: booking,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final serviceOptions = [
      ...widget.pandit.services,
      'Other Puja (Custom Ritual)',
    ];

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Book Appointment')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.pandit.name,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                DropdownButtonFormField<String>(
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                  dropdownColor: AppColors.cardDark,
                  decoration: const InputDecoration(
                    labelText: 'Select Service / Ritual',
                    labelStyle: TextStyle(
                      color: Colors.white54,
                    ),
                  ),
                  items: serviceOptions
                      .map(
                        (s) {
                          if (s == 'Other Puja (Custom Ritual)') {
                            return DropdownMenuItem(
                              value: s,
                              child: Text(
                                s,
                                style: const TextStyle(
                                  color: AppColors.gold,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          }
                          final dakshina = widget.pandit.getDakshina(s);
                          return DropdownMenuItem(
                            value: s,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(s, style: const TextStyle(color: Colors.white)),
                                const SizedBox(width: 10),
                                Text(
                                  '(Dakshina: ₹${dakshina.toInt()})',
                                  style: const TextStyle(color: AppColors.gold, fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          );
                        },
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedService = v),
                  validator: (v) =>
                  v == null ? 'Please select a service' : null,
                ),

                if (_selectedService != null && _selectedService != 'Other Puja (Custom Ritual)') ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.gold.withValues(alpha: 0.4)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.payments, color: AppColors.gold, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Pandit Dakshina for $_selectedService: ₹${widget.pandit.getDakshina(_selectedService!).toInt()}',
                            style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold, fontSize: 13.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                if (_selectedService == 'Other Puja (Custom Ritual)') ...[
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _customPujaController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Specify Custom Puja / Ritual Name',
                      hintText: 'e.g. Annaprashan, Gayatri Jaap, Shanti Path...',
                      hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
                      prefixIcon: const Icon(Icons.edit_note, color: AppColors.saffron),
                      filled: true,
                      fillColor: AppColors.cardDark,
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: AppColors.saffron, width: 1.5),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: AppColors.border.withValues(alpha: 0.6)),
                      ),
                    ),
                    validator: (v) {
                      if (_selectedService == 'Other Puja (Custom Ritual)' && (v == null || v.trim().isEmpty)) {
                        return 'Please specify your custom Puja name';
                      }
                      return null;
                    },
                  ),
                ],

                const SizedBox(height: 16),

                /// 📹 CONSULTATION MODE SELECTION
                if (_selectedService != null) ...[
                  const SizedBox(height: 16),
                  PujaSamagriRadioWidget(
                    serviceName: _selectedService!,
                    initialValue: _samagriBy,
                    onChanged: (val) {
                      setState(() {
                        _samagriBy = val;
                      });
                    },
                  ),
                ],

                Builder(builder: (context) {
                  final today = DateTime.now();
                  final todayDate = DateTime(today.year, today.month, today.day);
                  final futureBookings = _panditBookings.where((b) {
                    final bookingDate = DateTime(b.dateTime.year, b.dateTime.month, b.dateTime.day);
                    return !bookingDate.isBefore(todayDate);
                  }).toList();
                  if (futureBookings.isEmpty) return const SizedBox.shrink();
                  return Column(
                    children: [
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.redAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.redAccent.withValues(alpha: 0.4)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.event_busy, color: Colors.redAccent, size: 18),
                                SizedBox(width: 8),
                                Text(
                                  'Pandit Already Booked on These Dates:',
                                  style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 13),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: futureBookings.map((b) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: Colors.redAccent.withValues(alpha: 0.25),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.redAccent.withValues(alpha: 0.5)),
                                  ),
                                  child: Text(
                                    '🚫 ${b.dateTime.day}/${b.dateTime.month}/${b.dateTime.year} (${b.service})',
                                    style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.bold),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),


                const SizedBox(height: 16),

                InkWell(
                  onTap: _pickDateTime,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Preferred Date & Time',
                      labelStyle: TextStyle(
                        color: Colors.white54,
                      ),
                    ),
                    child: Text(
                      _selectedDateTime == null
                          ? 'Tap to choose'
                          : '${_selectedDateTime!.day}/${_selectedDateTime!.month}/${_selectedDateTime!.year} • ${_selectedDateTime!.hour.toString().padLeft(2, '0')}:${_selectedDateTime!.minute.toString().padLeft(2, '0')}',
                      style: TextStyle(
                        color: (_selectedDateTime != null && _getConflictForDate(_selectedDateTime!) != null)
                            ? Colors.redAccent
                            : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                if (_selectedDateTime != null && _getConflictForDate(_selectedDateTime!) != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.redAccent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.redAccent, width: 1.5),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.block, color: Colors.redAccent, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '🔴 DATE UNAVAILABLE: Pandit ${widget.pandit.name} is ALREADY BOOKED on this date (${_selectedDateTime!.day}/${_selectedDateTime!.month}/${_selectedDateTime!.year}). Please pick another date.',
                            style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // 🗺️ Integrated Google Maps Address Picker Widget
                GoogleMapAddressPicker(
                  key: _mapPickerKey,
                  addressController: _addressController,
                  labelText: 'Your Address',
                  hintText: 'Enter society, street, landmark...',
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Enter address' : null,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _phoneController,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Mobile Number',
                    labelStyle: TextStyle(
                      color: Colors.white54,
                    ),
                    floatingLabelStyle: TextStyle(
                      color: Colors.white38,
                    ),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (v) =>
                  v == null || v.length < 10 ? 'Invalid number' : null,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _messageController,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Message to Pandit (optional)',
                    labelStyle: TextStyle(
                      color: Colors.white54,
                    ),
                    floatingLabelStyle: TextStyle(
                      color: Colors.white38,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                PrimaryButton(
                  label: 'Confirm & Send Booking Request',
                  isLoading: _isSubmitting,
                  onPressed: _submitBooking,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
