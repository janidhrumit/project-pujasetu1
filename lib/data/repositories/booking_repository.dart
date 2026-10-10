import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/app_failure.dart';
import '../../core/errors/failure_type.dart';
import '../../core/errors/result.dart';
import '../../models/app_user.dart';
import '../../models/booking.dart';
import '../../models/pandit.dart';
import '../../services/booking_service.dart';

abstract class BookingRepository {
  Future<Result<Booking>> createBooking({
    required Pandit pandit,
    required AppUser client,
    required String service,
    required DateTime dateTime,
    required String address,
    double? latitude,
    double? longitude,
    required String clientPhone,
    String? messageForPandit,
    String? samagriBy,
  });

  Future<Result<List<Booking>>> getUserBookings(String userId);
  Future<Result<List<Booking>>> getPanditBookings(String panditId);
  Future<Result<void>> updateBookingStatus(String bookingId, BookingStatus newStatus);
  Future<Result<Booking>> getBookingById(String id);
}

class BookingRepositoryImpl implements BookingRepository {
  final BookingService _bookingService;

  BookingRepositoryImpl([BookingService? service])
      : _bookingService = service ?? BookingService();

  @override
  Future<Result<Booking>> createBooking({
    required Pandit pandit,
    required AppUser client,
    required String service,
    required DateTime dateTime,
    required String address,
    double? latitude,
    double? longitude,
    required String clientPhone,
    String? messageForPandit,
    String? samagriBy,
  }) async {
    try {
      if (address.trim().isEmpty) {
        return Result.failure(
          AppFailure.validation(message: 'Puja venue address is required.'),
        );
      }
      if (clientPhone.trim().isEmpty) {
        return Result.failure(
          AppFailure.validation(message: 'Contact phone number is required.'),
        );
      }

      final booking = await _bookingService.createBooking(
        pandit: pandit,
        client: client,
        service: service,
        dateTime: dateTime,
        address: address,
        latitude: latitude,
        longitude: longitude,
        clientPhone: clientPhone,
        messageForPandit: messageForPandit,
        samagriBy: samagriBy,
      );
      return Result.success(booking);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to create booking. Please try again.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<List<Booking>>> getUserBookings(String userId) async {
    try {
      final bookings = await _bookingService.getBookingsForUser(userId);
      return Result.success(bookings);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to fetch user bookings.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<List<Booking>>> getPanditBookings(String panditId) async {
    try {
      final bookings = await _bookingService.getBookingsForPandit(panditId);
      return Result.success(bookings);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to fetch Pandit bookings.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<void>> updateBookingStatus(
    String bookingId,
    BookingStatus newStatus,
  ) async {
    try {
      await _bookingService.updateBookingStatus(bookingId, newStatus);
      return Result.success(null);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to update booking status.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<Booking>> getBookingById(String id) async {
    try {
      // Find in local or recent bookings
      final allBookings = await _bookingService.getAllBookings();
      final match = allBookings.where((b) => b.id == id);
      if (match.isNotEmpty) {
        return Result.success(match.first);
      }
      return Result.failure(
        AppFailure.notFound(message: 'Booking not found for ID: $id'),
      );
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Error looking up booking.',
          technicalDetails: e.toString(),
        ),
      );
    }
  }
}

final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  return BookingRepositoryImpl();
});
