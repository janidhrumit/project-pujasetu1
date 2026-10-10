import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/booking_repository.dart';
import '../../../data/repositories/pandit_repository.dart';
import '../../../models/booking.dart';
import '../../../models/pandit.dart';
import '../../../services/booking_service.dart';
import '../../../services/pandit_service.dart';
import '../../auth/providers/auth_providers.dart';

/// Legacy service providers maintained for backwards compatibility
final panditServiceProvider = Provider<PanditService>((ref) {
  return PanditService();
});

final bookingServiceProvider = Provider<BookingService>((ref) {
  return BookingService();
});

/// Fetches list of available pandits via PanditRepository
final panditListProvider = FutureProvider<List<Pandit>>((ref) async {
  final repo = ref.watch(panditRepositoryProvider);
  final result = await repo.getPandits();

  return result.when(
    success: (list) =>
        list.isNotEmpty ? list : List<Pandit>.from(PanditService.defaultPandits),
    failure: (_) => List<Pandit>.from(PanditService.defaultPandits),
  );
});

/// Active search query entered by the Yajman (user)
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Computed provider returning filtered pandits matching the current search query
final searchedPanditListProvider = Provider<AsyncValue<List<Pandit>>>((ref) {
  final panditsAsync = ref.watch(panditListProvider);
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();

  return panditsAsync.whenData((pandits) {
    if (query.isEmpty) return pandits;

    return pandits.where((p) {
      final nameMatch = p.name.toLowerCase().contains(query);
      final serviceMatch =
          p.services.any((s) => s.toLowerCase().contains(query));
      final bioMatch = p.bio.toLowerCase().contains(query);
      final tagMatch = p.tags.any((t) => t.toLowerCase().contains(query));
      final langMatch =
          p.languages.any((l) => l.toLowerCase().contains(query));

      return nameMatch || serviceMatch || bioMatch || tagMatch || langMatch;
    }).toList();
  });
});

/// Fetches bookings for the currently authenticated devotee via BookingRepository
final userBookingsProvider = FutureProvider<List<Booking>>((ref) async {
  final auth = ref.watch(authControllerProvider);
  final user = auth.user;
  if (user == null) return [];

  final repo = ref.watch(bookingRepositoryProvider);
  final result = await repo.getUserBookings(user.id);

  return result.when(
    success: (list) => list,
    failure: (_) => [],
  );
});

final allBookingsProvider = FutureProvider<List<Booking>>((ref) async {
  final service = ref.watch(bookingServiceProvider);
  return service.getAllBookings();
});
