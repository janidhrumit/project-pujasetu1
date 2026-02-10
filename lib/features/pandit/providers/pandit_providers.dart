import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/booking.dart';
import '../../auth/providers/auth_providers.dart';
import '../../user/providers/user_providers.dart';

/// ================= SAFE BOOKINGS PROVIDER =================
/// Never crashes
/// Never blocks UI
/// Returns [] on any error
final panditBookingsProvider = FutureProvider.autoDispose<List<Booking>>((ref) async {
  try {
    // 1. 'watch' का उपयोग करें ताकि यूजर के आते ही यह दोबारा चले
    final auth = ref.watch(authControllerProvider);
    final user = auth.user;

    // 2. अगर यूजर अभी लोड हो रहा है, तो रुकें (Blank screen से बचने के लिए)
    if (user == null) {
      return [];
    }

    final bookingService = ref.read(bookingServiceProvider);

    // डेटा फेच करें
    final bookings = await bookingService.getBookingsForPandit(user.id);

    return bookings ?? [];
  } catch (e, st) {
    print('Pandit bookings error: $e');
    return [];
  }
});
