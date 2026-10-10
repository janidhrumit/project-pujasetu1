import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/models/payment.dart';

void main() {
  group('DakshinaPayment Model Tests', () {
    test('creates DakshinaPayment and converts to/from Map correctly', () {
      final now = DateTime(2026, 9, 15, 10, 30);
      final payment = DakshinaPayment(
        transactionId: 'TXN_TEST_101',
        bookingId: 'booking_123',
        userId: '2',
        userName: 'Dhrumit',
        panditId: 'p1',
        panditName: 'Pandit Yogeshbhai Jani',
        serviceName: 'Navchandi Yagna',
        amount: 11000.0,
        paymentMethod: 'Google Pay (UPI)',
        status: 'Success',
        dateTime: now,
      );

      expect(payment.amount, 11000.0);
      expect(payment.transactionId, 'TXN_TEST_101');
      expect(payment.status, 'Success');

      final map = payment.toMap();
      final restored = DakshinaPayment.fromMap(map);

      expect(restored.transactionId, payment.transactionId);
      expect(restored.amount, 11000.0);
      expect(restored.panditName, 'Pandit Yogeshbhai Jani');
      expect(restored.paymentMethod, 'Google Pay (UPI)');
    });
  });
}
