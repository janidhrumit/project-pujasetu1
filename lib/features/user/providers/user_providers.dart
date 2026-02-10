import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/booking.dart';
import '../../../models/pandit.dart';
import '../../../services/booking_service.dart';
import '../../../services/pandit_service.dart';
import '../../auth/providers/auth_providers.dart';

final panditServiceProvider = Provider<PanditService>((ref) {
  return PanditService();
});

final bookingServiceProvider = Provider<BookingService>((ref) {
  return BookingService();
});

final panditListProvider = FutureProvider<List<Pandit>>((ref) async {
  final service = ref.watch(panditServiceProvider);
  return service.fetchPandits();
});

final userBookingsProvider = FutureProvider<List<Booking>>((ref) async {
  final auth = ref.watch(authControllerProvider);
  final user = auth.user;
  if (user == null) return [];
  final service = ref.watch(bookingServiceProvider);
  return service.getBookingsForUser(user.id);
});
