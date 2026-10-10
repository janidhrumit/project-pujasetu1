import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/errors/app_failure.dart';
import '../../core/errors/failure_type.dart';
import '../../core/errors/result.dart';
import '../../models/whatsapp_alert.dart';
import '../../services/whatsapp_service.dart';

abstract class WhatsAppRepository {
  Future<Result<WhatsAppAlert>> sendAlert({
    required String bookingId,
    required String recipientId,
    required String recipientName,
    required String recipientPhone,
    required WhatsAppNotificationType notificationType,
    required String message,
    String? templateName,
  });

  Future<Result<List<WhatsAppAlert>>> getAlertLogs({
    String? recipientId,
    String? bookingId,
  });
}

class WhatsAppRepositoryImpl implements WhatsAppRepository {
  final WhatsAppService _service;

  WhatsAppRepositoryImpl([WhatsAppService? service])
      : _service = service ?? WhatsAppService();

  @override
  Future<Result<WhatsAppAlert>> sendAlert({
    required String bookingId,
    required String recipientId,
    required String recipientName,
    required String recipientPhone,
    required WhatsAppNotificationType notificationType,
    required String message,
    String? templateName,
  }) async {
    try {
      final alert = await _service.sendAlert(
        bookingId: bookingId,
        recipientId: recipientId,
        recipientName: recipientName,
        recipientPhone: recipientPhone,
        notificationType: notificationType,
        message: message,
        templateName: templateName,
      );
      return Result.success(alert);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to send WhatsApp alert via provider.',
          type: FailureType.network,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<List<WhatsAppAlert>>> getAlertLogs({
    String? recipientId,
    String? bookingId,
  }) async {
    try {
      final logs = await _service.getAlertLogs(
        recipientId: recipientId,
        bookingId: bookingId,
      );
      return Result.success(logs);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Unable to retrieve WhatsApp alert delivery logs.',
          technicalDetails: e.toString(),
        ),
      );
    }
  }
}

final whatsAppRepositoryProvider = Provider<WhatsAppRepository>((ref) {
  return WhatsAppRepositoryImpl();
});
