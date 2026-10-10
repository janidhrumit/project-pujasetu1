import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/app_failure.dart';
import '../../core/errors/failure_type.dart';
import '../../core/errors/result.dart';
import '../../models/payment.dart';
import '../../services/payment_service.dart';

abstract class PaymentRepository {
  Future<Result<DakshinaPayment>> processPayment({
    required String bookingId,
    required String userId,
    required String userName,
    required String panditId,
    required String panditName,
    required String serviceName,
    required double amount,
    required String paymentMethod,
    bool simulateFailure = false,
  });

  Future<Result<List<DakshinaPayment>>> getPaymentsForUser(String userId);
  Future<Result<List<DakshinaPayment>>> getPaymentsForPandit(String panditId);
}

class PaymentRepositoryImpl implements PaymentRepository {
  @override
  Future<Result<DakshinaPayment>> processPayment({
    required String bookingId,
    required String userId,
    required String userName,
    required String panditId,
    required String panditName,
    required String serviceName,
    required double amount,
    required String paymentMethod,
    bool simulateFailure = false,
  }) async {
    try {
      if (amount <= 0) {
        return Result.failure(
          AppFailure.validation(message: 'Payment amount must be greater than zero.'),
        );
      }

      if (simulateFailure) {
        return Result.failure(
          const AppFailure(
            message: 'Dakshina transaction failed. Please check your bank/UPI.',
            type: FailureType.network,
          ),
        );
      }

      final payment = await PaymentService.processPayment(
        bookingId: bookingId,
        userId: userId,
        userName: userName,
        panditId: panditId,
        panditName: panditName,
        serviceName: serviceName,
        amount: amount,
        paymentMethod: paymentMethod,
      );

      if (payment.status == 'Failed') {
        return Result.failure(
          const AppFailure(
            message: 'Dakshina transaction failed. Please check your bank/UPI.',
            type: FailureType.network,
          ),
        );
      }

      return Result.success(payment);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Error processing Dakshina payment.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<List<DakshinaPayment>>> getPaymentsForUser(String userId) async {
    try {
      final payments = await PaymentService.getPaymentsForUser(userId);
      return Result.success(payments);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to fetch devotee payment history.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<List<DakshinaPayment>>> getPaymentsForPandit(String panditId) async {
    try {
      final payments = await PaymentService.getPaymentsForPandit(panditId);
      return Result.success(payments);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to fetch Pandit Dakshina history.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }
}

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepositoryImpl();
});
