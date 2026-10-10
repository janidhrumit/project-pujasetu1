import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/core/errors/failure_type.dart';
import 'package:pujasetu1/data/repositories/payment_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late PaymentRepository repository;

  setUp(() {
    repository = PaymentRepositoryImpl();
  });

  group('PaymentRepository Unit Tests', () {
    test('processPayment fails with validation error when amount <= 0', () async {
      final result = await repository.processPayment(
        bookingId: 'test_booking_0',
        userId: '2',
        userName: 'Devotee',
        panditId: 'p1',
        panditName: 'Pandit Yogeshbhai Jani',
        serviceName: 'Navchandi Yagna',
        amount: 0.0,
        paymentMethod: 'Google Pay (UPI)',
      );

      expect(result.isFailure, isTrue);
      expect(result.failureOrNull?.type, FailureType.validation);
    });

    test('processPayment records successful transaction with valid details', () async {
      final result = await repository.processPayment(
        bookingId: 'test_booking_1',
        userId: 'user_101',
        userName: 'Dhrumit',
        panditId: 'p1',
        panditName: 'Pandit Yogeshbhai Jani',
        serviceName: 'Randal Ma Puja',
        amount: 3100.0,
        paymentMethod: 'Google Pay (UPI)',
      );

      expect(result.isSuccess, isTrue);
      final payment = result.dataOrNull;
      expect(payment, isNotNull);
      expect(payment!.amount, 3100.0);
      expect(payment.status, 'Success');
      expect(payment.panditId, 'p1');
    });

    test('getPaymentsForUser retrieves list of payments for user', () async {
      final result = await repository.getPaymentsForUser('2');
      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull, isNotNull);
    });

    test('getPaymentsForPandit retrieves list of payments for pandit', () async {
      final result = await repository.getPaymentsForPandit('p1');
      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull, isNotNull);
    });
  });
}
