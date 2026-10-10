import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment.freezed.dart';
part 'payment.g.dart';

@freezed
class DakshinaPayment with _$DakshinaPayment {
  const factory DakshinaPayment({
    required String transactionId,
    String? bookingId,
    String? userId,
    String? userName,
    String? panditId,
    String? panditName,
    String? serviceName,
    required double amount,
    required String paymentMethod,
    required String status,
    required DateTime dateTime,
  }) = _DakshinaPayment;

  const DakshinaPayment._();

  factory DakshinaPayment.fromJson(Map<String, dynamic> json) =>
      _$DakshinaPaymentFromJson(json);

  factory DakshinaPayment.fromMap(Map<String, dynamic> map) {
    return DakshinaPayment(
      transactionId: map['transactionId'] ?? '',
      bookingId: map['bookingId'],
      userId: map['userId'],
      userName: map['userName'],
      panditId: map['panditId'],
      panditName: map['panditName'],
      serviceName: map['serviceName'],
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: map['paymentMethod'] ?? 'UPI',
      status: map['status'] ?? 'Success',
      dateTime: map['dateTime'] != null
          ? DateTime.parse(map['dateTime'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'transactionId': transactionId,
      'bookingId': bookingId,
      'userId': userId,
      'userName': userName,
      'panditId': panditId,
      'panditName': panditName,
      'serviceName': serviceName,
      'amount': amount,
      'paymentMethod': paymentMethod,
      'status': status,
      'dateTime': dateTime.toIso8601String(),
    };
  }
}
