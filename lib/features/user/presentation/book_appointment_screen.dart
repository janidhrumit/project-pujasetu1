import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/booking.dart';
import '../../../models/pandit.dart';
import '../../auth/providers/auth_providers.dart';
import '../providers/user_providers.dart';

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
  String? _selectedService;
  DateTime? _selectedDateTime;
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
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
    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null) return;

    setState(() {
      _selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedService == null || _selectedDateTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select service and date/time')),
      );
      return;
    }

    final user = ref.read(authControllerProvider).user;
    if (user == null) return;

    setState(() => _isSubmitting = true);

    final bookingService = ref.read(bookingServiceProvider);
    final Booking booking = await bookingService.createBooking(
      pandit: widget.pandit,
      client: user,
      service: _selectedService!,
      dateTime: _selectedDateTime!,
      address: _addressController.text.trim(),
      clientPhone: _phoneController.text.trim(),
      messageForPandit: _messageController.text.trim().isEmpty
          ? null
          : _messageController.text.trim(),
    );

    if (!mounted) return;

    setState(() => _isSubmitting = false);

    // ✅ IMPORTANT FIX: use push (not go)
    context.push(
      AppRoutes.bookingConfirmation,
      extra: booking,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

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
                  ),
                ),
                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  decoration:
                      const InputDecoration(labelText: 'Select Service'),
                  items: widget.pandit.services
                      .map(
                        (s) => DropdownMenuItem(
                          value: s,
                          child: Text(s),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedService = v),
                  validator: (v) =>
                      v == null ? 'Please select a service' : null,
                ),

                const SizedBox(height: 16),

                InkWell(
                  onTap: _pickDateTime,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Preferred Date & Time',
                    ),
                    child: Text(
                      _selectedDateTime == null
                          ? 'Tap to choose'
                          : _selectedDateTime.toString(),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _addressController,
                  decoration:
                      const InputDecoration(labelText: 'Your Address'),
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Enter address' : null,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _phoneController,
                  decoration:
                      const InputDecoration(labelText: 'Mobile Number'),
                  keyboardType: TextInputType.phone,
                  validator: (v) =>
                      v == null || v.length < 10 ? 'Invalid number' : null,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _messageController,
                  decoration: const InputDecoration(
                    labelText: 'Message to Pandit (optional)',
                  ),
                ),

                const SizedBox(height: 24),

                PrimaryButton(
                  label: 'Confirm Booking',
                  isLoading: _isSubmitting,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
