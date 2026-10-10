// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DakshinaPaymentImpl _$$DakshinaPaymentImplFromJson(
        Map<String, dynamic> json) =>
    _$DakshinaPaymentImpl(
      transactionId: json['transactionId'] as String,
      bookingId: json['bookingId'] as String?,
      userId: json['userId'] as String?,
      userName: json['userName'] as String?,
      panditId: json['panditId'] as String?,
      panditName: json['panditName'] as String?,
      serviceName: json['serviceName'] as String?,
      amount: (json['amount'] as num).toDouble(),
      paymentMethod: json['paymentMethod'] as String,
      status: json['status'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
    );

Map<String, dynamic> _$$DakshinaPaymentImplToJson(
        _$DakshinaPaymentImpl instance) =>
    <String, dynamic>{
      'transactionId': instance.transactionId,
      'bookingId': instance.bookingId,
      'userId': instance.userId,
      'userName': instance.userName,
      'panditId': instance.panditId,
      'panditName': instance.panditName,
      'serviceName': instance.serviceName,
      'amount': instance.amount,
      'paymentMethod': instance.paymentMethod,
      'status': instance.status,
      'dateTime': instance.dateTime.toIso8601String(),
    };
