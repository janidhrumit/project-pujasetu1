import 'package:flutter/material.dart';
import '../../../models/booking.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final Booking booking;

  const BookingConfirmationScreen({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Booking Confirmed'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.check_circle,
                size: 80,
                color: Colors.green,
              ),
              const SizedBox(height: 20),
              Text(
                'Your booking is confirmed 🎉',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text('Service: ${booking.service}'),
              Text('Date: ${booking.dateTime}'),
              Text('Address: ${booking.address}'),
              if (booking.messageForPandit != null)
                Text('Message: ${booking.messageForPandit}'),
            ],
          ),
        ),
      ),
    );
  }
}
