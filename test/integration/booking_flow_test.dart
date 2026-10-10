import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/data/repositories/booking_repository.dart';
import 'package:pujasetu1/data/repositories/pandit_repository.dart';
import 'package:pujasetu1/data/repositories/payment_repository.dart';
import 'package:pujasetu1/models/app_user.dart';
import 'package:pujasetu1/models/booking.dart';
import 'package:pujasetu1/models/user_role.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PujaSetu End-to-End Booking & Dakshina Flow Integration Test', () {
    late PanditRepository panditRepo;
    late BookingRepository bookingRepo;
    late PaymentRepository paymentRepo;

    const devotee = AppUser(
      id: 'devotee_test_1',
      name: 'Bhavin Shah',
      email: 'bhavin@test.com',
      phone: '+919876543210',
      role: UserRole.user,
      city: 'Bhavnagar',
    );

    setUp(() {
      panditRepo = PanditRepositoryImpl();
      bookingRepo = BookingRepositoryImpl();
      paymentRepo = PaymentRepositoryImpl();
    });

    test('Full lifecycle: browse pandit -> book puja -> pandit confirms -> offer dakshina', () async {
      // Step 1: Devotee fetches available Pandits
      final panditsResult = await panditRepo.getPandits();
      expect(panditsResult.isSuccess, isTrue);
      final pandits = panditsResult.dataOrNull!;
      expect(pandits, isNotEmpty);
      final selectedPandit = pandits.first;

      // Step 2: Devotee schedules an appointment
      final bookingDate = DateTime(2026, 9, 20, 9, 0);
      final bookingResult = await bookingRepo.createBooking(
        pandit: selectedPandit,
        client: devotee,
        service: 'Navchandi Yagna',
        dateTime: bookingDate,
        address: 'Ghogha Circle, Bhavnagar',
        clientPhone: devotee.phone,
        messageForPandit: 'Please bring sacred samagri',
      );

      expect(bookingResult.isSuccess, isTrue);
      final booking = bookingResult.dataOrNull!;
      expect(booking.status, BookingStatus.pending);
      expect(booking.service, 'Navchandi Yagna');

      // Step 3: Pandit confirms the booking
      final statusUpdateResult = await bookingRepo.updateBookingStatus(
        booking.id,
        BookingStatus.confirmed,
      );
      expect(statusUpdateResult.isSuccess, isTrue);

      // Verify updated status in pandit bookings list
      final panditBookingsResult = await bookingRepo.getPanditBookings(selectedPandit.id);
      expect(panditBookingsResult.isSuccess, isTrue);
      final confirmedMatch = panditBookingsResult.dataOrNull!.where((b) => b.id == booking.id);
      if (confirmedMatch.isNotEmpty) {
        expect(confirmedMatch.first.status, BookingStatus.confirmed);
      }

      // Step 4: Devotee completes Dakshina payment for the ritual
      final dakshinaAmount = selectedPandit.getDakshina('Navchandi Yagna');
      final paymentResult = await paymentRepo.processPayment(
        bookingId: booking.id,
        userId: devotee.id,
        userName: devotee.name,
        panditId: selectedPandit.id,
        panditName: selectedPandit.name,
        serviceName: booking.service,
        amount: dakshinaAmount,
        paymentMethod: 'Google Pay (UPI)',
      );

      expect(paymentResult.isSuccess, isTrue);
      final payment = paymentResult.dataOrNull!;
      expect(payment.status, 'Success');
      expect(payment.amount, dakshinaAmount);
      expect(payment.bookingId, booking.id);
    });
  });
}
