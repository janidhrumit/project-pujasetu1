import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/booking_repository.dart';
import '../../../models/booking.dart';
import '../../auth/providers/auth_providers.dart';

/// ================= SAFE BOOKINGS PROVIDER =================
/// Fetches appointments for the authenticated Pandit via BookingRepository
final panditBookingsProvider =
    FutureProvider.autoDispose<List<Booking>>((ref) async {
  final auth = ref.watch(authControllerProvider);
  final user = auth.user;

  if (user == null) {
    return [];
  }

  final repo = ref.read(bookingRepositoryProvider);
  final result = await repo.getPanditBookings(user.id);

  return result.when(
    success: (bookings) => bookings,
    failure: (_) => [],
  );
});
