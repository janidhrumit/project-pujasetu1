import 'pandit.dart';
import 'app_user.dart';

enum BookingStatus { confirmed, pending }

class Booking {
  final String id;
  final Pandit pandit;
  final AppUser client;
  final String service;
  final DateTime dateTime;
  final String address;
  final String clientPhone;
  final BookingStatus status;
  final String? messageForPandit;

  Booking({
    required this.id,
    required this.pandit,
    required this.client,
    required this.service,
    required this.dateTime,
    required this.address,
    required this.clientPhone,
    required this.status,
    this.messageForPandit,
  });
}

