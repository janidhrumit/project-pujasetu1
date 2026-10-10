import 'dart:convert';

/// Types of automated WhatsApp alerts sent by PujaSetu
enum WhatsAppNotificationType {
  bookingCreated,
  bookingConfirmed,
  bookingCancelled,
  muhuratReminder24h,
  muhuratReminder1h;

  String get displayName {
    switch (this) {
      case WhatsAppNotificationType.bookingCreated:
        return 'Booking Created';
      case WhatsAppNotificationType.bookingConfirmed:
        return 'Booking Confirmed';
      case WhatsAppNotificationType.bookingCancelled:
        return 'Booking Cancelled';
      case WhatsAppNotificationType.muhuratReminder24h:
        return '24-Hour Muhurat Reminder';
      case WhatsAppNotificationType.muhuratReminder1h:
        return '1-Hour Urgent Muhurat Reminder';
    }
  }
}

/// Delivery status of the WhatsApp message via Twilio / WATI provider
enum WhatsAppDeliveryStatus {
  pending,
  sent,
  delivered,
  read,
  failed;

  String get iconSymbol {
    switch (this) {
      case WhatsAppDeliveryStatus.pending:
        return '⏳';
      case WhatsAppDeliveryStatus.sent:
        return '✓';
      case WhatsAppDeliveryStatus.delivered:
        return '✓✓';
      case WhatsAppDeliveryStatus.read:
        return '✓✓ (Blue)';
      case WhatsAppDeliveryStatus.failed:
        return '❌';
    }
  }
}

/// WhatsApp Alert Log & Notification Entity
class WhatsAppAlert {
  final String id;
  final String bookingId;
  final String recipientId;
  final String recipientName;
  final String recipientPhone;
  final WhatsAppNotificationType notificationType;
  final String message;
  final WhatsAppDeliveryStatus status;
  final DateTime? sentAt;
  final String? providerMessageId;
  final String? errorMessage;
  final int retryCount;
  final String templateName;
  final String idempotencyKey;

  const WhatsAppAlert({
    required this.id,
    required this.bookingId,
    required this.recipientId,
    required this.recipientName,
    required this.recipientPhone,
    required this.notificationType,
    required this.message,
    this.status = WhatsAppDeliveryStatus.pending,
    this.sentAt,
    this.providerMessageId,
    this.errorMessage,
    this.retryCount = 0,
    required this.templateName,
    required this.idempotencyKey,
  });

  WhatsAppAlert copyWith({
    String? id,
    String? bookingId,
    String? recipientId,
    String? recipientName,
    String? recipientPhone,
    WhatsAppNotificationType? notificationType,
    String? message,
    WhatsAppDeliveryStatus? status,
    DateTime? sentAt,
    String? providerMessageId,
    String? errorMessage,
    int? retryCount,
    String? templateName,
    String? idempotencyKey,
  }) {
    return WhatsAppAlert(
      id: id ?? this.id,
      bookingId: bookingId ?? this.bookingId,
      recipientId: recipientId ?? this.recipientId,
      recipientName: recipientName ?? this.recipientName,
      recipientPhone: recipientPhone ?? this.recipientPhone,
      notificationType: notificationType ?? this.notificationType,
      message: message ?? this.message,
      status: status ?? this.status,
      sentAt: sentAt ?? this.sentAt,
      providerMessageId: providerMessageId ?? this.providerMessageId,
      errorMessage: errorMessage ?? this.errorMessage,
      retryCount: retryCount ?? this.retryCount,
      templateName: templateName ?? this.templateName,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bookingId': bookingId,
      'recipientId': recipientId,
      'recipientName': recipientName,
      'recipientPhone': recipientPhone,
      'notificationType': notificationType.name,
      'message': message,
      'status': status.name,
      'sentAt': sentAt?.toIso8601String(),
      'providerMessageId': providerMessageId,
      'errorMessage': errorMessage,
      'retryCount': retryCount,
      'templateName': templateName,
      'idempotencyKey': idempotencyKey,
    };
  }

  factory WhatsAppAlert.fromMap(Map<String, dynamic> map) {
    WhatsAppNotificationType parsedType;
    final typeStr = (map['notificationType'] as String?)?.toLowerCase();
    switch (typeStr) {
      case 'bookingconfirmed':
        parsedType = WhatsAppNotificationType.bookingConfirmed;
        break;
      case 'bookingcancelled':
        parsedType = WhatsAppNotificationType.bookingCancelled;
        break;
      case 'muhuratreminder24h':
        parsedType = WhatsAppNotificationType.muhuratReminder24h;
        break;
      case 'muhuratreminder1h':
        parsedType = WhatsAppNotificationType.muhuratReminder1h;
        break;
      case 'bookingcreated':
      default:
        parsedType = WhatsAppNotificationType.bookingCreated;
    }

    WhatsAppDeliveryStatus parsedStatus;
    final statusStr = (map['status'] as String?)?.toLowerCase();
    switch (statusStr) {
      case 'sent':
        parsedStatus = WhatsAppDeliveryStatus.sent;
        break;
      case 'delivered':
        parsedStatus = WhatsAppDeliveryStatus.delivered;
        break;
      case 'read':
        parsedStatus = WhatsAppDeliveryStatus.read;
        break;
      case 'failed':
        parsedStatus = WhatsAppDeliveryStatus.failed;
        break;
      case 'pending':
      default:
        parsedStatus = WhatsAppDeliveryStatus.pending;
    }

    return WhatsAppAlert(
      id: map['id'] ?? '',
      bookingId: map['bookingId'] ?? '',
      recipientId: map['recipientId'] ?? '',
      recipientName: map['recipientName'] ?? 'Recipient',
      recipientPhone: map['recipientPhone'] ?? '',
      notificationType: parsedType,
      message: map['message'] ?? '',
      status: parsedStatus,
      sentAt: map['sentAt'] != null
          ? DateTime.parse(map['sentAt'] as String)
          : null,
      providerMessageId: map['providerMessageId'] as String?,
      errorMessage: map['errorMessage'] as String?,
      retryCount: map['retryCount'] as int? ?? 0,
      templateName: map['templateName'] ?? 'default_vedic_template',
      idempotencyKey: map['idempotencyKey'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory WhatsAppAlert.fromJson(String source) =>
      WhatsAppAlert.fromMap(json.decode(source) as Map<String, dynamic>);
}
