import 'pandit.dart';
import 'app_user.dart';

enum BookingStatus { pending, confirmed, cancelled, transferred }

class Booking {
  final String id;
  final Pandit pandit;
  final AppUser client;
  final String service;
  final DateTime dateTime;
  final String address;
  final double? latitude;
  final double? longitude;
  final String clientPhone;
  final BookingStatus status;
  final String? messageForPandit;
  final String? samagriBy;
  final Pandit? originalPandit;
  final Pandit? transferredToPandit;
  final String? transferReason;
  final bool isTransferred;

  Booking({
    required this.id,
    required this.pandit,
    required this.client,
    required this.service,
    required this.dateTime,
    required this.address,
    this.latitude,
    this.longitude,
    required this.clientPhone,
    required this.status,
    this.messageForPandit,
    this.samagriBy = 'Yajman will bring Puja Samagri',
    this.originalPandit,
    this.transferredToPandit,
    this.transferReason,
    this.isTransferred = false,
  });

  Booking copyWith({
    String? id,
    Pandit? pandit,
    AppUser? client,
    String? service,
    DateTime? dateTime,
    String? address,
    double? latitude,
    double? longitude,
    String? clientPhone,
    BookingStatus? status,
    String? messageForPandit,
    String? samagriBy,
    Pandit? originalPandit,
    Pandit? transferredToPandit,
    String? transferReason,
    bool? isTransferred,
  }) {
    return Booking(
      id: id ?? this.id,
      pandit: pandit ?? this.pandit,
      client: client ?? this.client,
      service: service ?? this.service,
      dateTime: dateTime ?? this.dateTime,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      clientPhone: clientPhone ?? this.clientPhone,
      status: status ?? this.status,
      messageForPandit: messageForPandit ?? this.messageForPandit,
      samagriBy: samagriBy ?? this.samagriBy,
      originalPandit: originalPandit ?? this.originalPandit,
      transferredToPandit: transferredToPandit ?? this.transferredToPandit,
      transferReason: transferReason ?? this.transferReason,
      isTransferred: isTransferred ?? this.isTransferred,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'pandit': pandit.toMap(),
      'client': client.toMap(),
      'service': service,
      'dateTime': dateTime.toIso8601String(),
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'clientPhone': clientPhone,
      'status': status.name,
      'messageForPandit': messageForPandit,
      'samagriBy': samagriBy,
      'originalPandit': originalPandit?.toMap(),
      'transferredToPandit': transferredToPandit?.toMap(),
      'transferReason': transferReason,
      'isTransferred': isTransferred,
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    final statusStr = (map['status'] as String?)?.toLowerCase() ?? 'pending';
    BookingStatus status;
    if (statusStr == 'confirmed') {
      status = BookingStatus.confirmed;
    } else if (statusStr == 'cancelled' || statusStr == 'rejected') {
      status = BookingStatus.cancelled;
    } else if (statusStr == 'transferred') {
      status = BookingStatus.transferred;
    } else {
      status = BookingStatus.pending;
    }

    return Booking(
      id: map['id'] ?? '',
      pandit: Pandit.fromMap(map['pandit'] as Map<String, dynamic>),
      client: AppUser.fromMap(map['client'] as Map<String, dynamic>),
      service: map['service'] ?? '',
      dateTime: DateTime.parse(map['dateTime'] as String),
      address: map['address'] ?? '',
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      clientPhone: map['clientPhone'] ?? '',
      status: status,
      messageForPandit: map['messageForPandit'] as String?,
      samagriBy: map['samagriBy'] as String? ?? 'Yajman will bring Puja Samagri',
      originalPandit: map['originalPandit'] != null
          ? Pandit.fromMap(map['originalPandit'] as Map<String, dynamic>)
          : null,
      transferredToPandit: map['transferredToPandit'] != null
          ? Pandit.fromMap(map['transferredToPandit'] as Map<String, dynamic>)
          : null,
      transferReason: map['transferReason'] as String?,
      isTransferred: map['isTransferred'] as bool? ?? false,
    );
  }
}



