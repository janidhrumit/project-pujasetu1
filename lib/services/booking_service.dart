import 'dart:async';

import '../models/app_user.dart';
import '../models/booking.dart';
import '../models/pandit.dart';

class BookingService {
  final List<Booking> _bookings = [];

  Future<Booking> createBooking({
    required Pandit pandit,
    required AppUser client,
    required String service,
    required DateTime dateTime,
    required String address,
    required String clientPhone,
    String? messageForPandit,
  }) async {
    await Future.delayed(const Duration(milliseconds: 700));

    final booking = Booking(
      id: 'b${_bookings.length + 1}',
      pandit: pandit,
      client: client,
      service: service,
      dateTime: dateTime,
      address: address,
      clientPhone: clientPhone,
      status: BookingStatus.confirmed,
      messageForPandit: messageForPandit,
    );

    _bookings.add(booking);
    return booking;
  }

  Future<List<Booking>> getBookingsForUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _bookings.where((b) => b.client.id == userId).toList();
  }

  Future<List<Booking>> getBookingsForPandit(String panditId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _bookings.where((b) => b.pandit.id == panditId).toList();
  }

  List<Booking> get allBookings => List.unmodifiable(_bookings);
}

