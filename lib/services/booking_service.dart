import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_user.dart';
import '../models/booking.dart';
import '../models/pandit.dart';
import 'notification_service.dart';
import 'whatsapp_service.dart';

class BookingService {
  final FirebaseFirestore? _customFirestore;
  final WhatsAppService _whatsAppService;

  BookingService({
    FirebaseFirestore? firestore,
    WhatsAppService? whatsAppService,
  })  : _customFirestore = firestore,
        _whatsAppService = whatsAppService ?? WhatsAppService();

  CollectionReference? get _bookingsCollection {
    try {
      return (_customFirestore ?? FirebaseFirestore.instance).collection('bookings');
    } catch (_) {
      return null;
    }
  }

  // In-memory local bookings cache to guarantee instant UI updates even if Firestore permissions/network fail
  static final List<Booking> _localBookings = [];

  Future<Booking> createBooking({
    required Pandit pandit,
    required AppUser client,
    required String service,
    required DateTime dateTime,
    required String address,
    double? latitude,
    double? longitude,
    required String clientPhone,
    String? messageForPandit,
    String? samagriBy,
  }) async {
    final collection = _bookingsCollection;
    final docId = collection?.doc().id ?? 'booking_${DateTime.now().millisecondsSinceEpoch}';

    final booking = Booking(
      id: docId,
      pandit: pandit,
      client: client,
      service: service,
      dateTime: dateTime,
      address: address,
      latitude: latitude,
      longitude: longitude,
      clientPhone: clientPhone,
      status: BookingStatus.pending, // Initial state: Request Pending
      messageForPandit: messageForPandit,
      samagriBy: samagriBy ?? 'Yajman will bring Puja Samagri',
    );

    _localBookings.add(booking);

    if (collection != null) {
      try {
        debugPrint('DEBUG: Attempting to save booking ${booking.id} to Firestore collection "bookings"...');
        await collection.doc(docId).set(booking.toMap());
        debugPrint('DEBUG SUCCESS: Saved booking ${booking.id} into Firestore bookings collection!');
      } catch (e, st) {
        debugPrint('DEBUG ERROR writing booking to Firestore: $e\n$st');
      }
    }

    // 📲 Trigger automated WhatsApp alerts for Booking Created
    try {
      await _whatsAppService.sendBookingCreatedAlerts(booking);
    } catch (e) {
      debugPrint('WhatsApp alert send error (non-fatal): $e');
    }

    return booking;
  }

  Future<void> updateBookingStatus(String bookingId, BookingStatus newStatus) async {
    // 1. Update in local cache
    final index = _localBookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      _localBookings[index] = _localBookings[index].copyWith(status: newStatus);
      final booking = _localBookings[index];
      if (newStatus == BookingStatus.cancelled) {
        NotificationService.addNotification(
          recipientId: booking.client.id,
          title: 'Booking Request Cancelled ❌',
          body: 'Pandit ${booking.pandit.name} has cancelled your request for ${booking.service}. Please search and book another Pandit from the list.',
          type: 'booking',
          payload: booking.id,
        );
        // 📲 WhatsApp cancellation alert
        _whatsAppService.sendBookingCancelledAlerts(booking);
      } else if (newStatus == BookingStatus.confirmed) {
        NotificationService.addNotification(
          recipientId: booking.client.id,
          title: 'Booking Confirmed! 🙏',
          body: 'Pandit ${booking.pandit.name} has accepted your booking request for ${booking.service}.',
          type: 'booking',
          payload: booking.id,
        );
        // 📲 WhatsApp confirmation alert
        _whatsAppService.sendBookingConfirmedAlerts(booking);
      }
    }

    // 2. Update in Firestore
    final collection = _bookingsCollection;
    if (collection != null) {
      try {
        debugPrint('DEBUG: Updating status of booking $bookingId to ${newStatus.name} in Firestore...');
        await collection.doc(bookingId).set({
          'status': newStatus.name,
        }, SetOptions(merge: true));
        debugPrint('DEBUG SUCCESS: Updated status of booking $bookingId in Firestore.');
      } catch (e) {
        debugPrint('Error updating booking status in Firestore: $e');
      }
    }
  }

  Future<void> transferBooking({
    required String bookingId,
    required Pandit newPandit,
    required String reason,
  }) async {
    // 1. Update in local cache
    final index = _localBookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      final oldBooking = _localBookings[index];
      final originalPandit = oldBooking.originalPandit ?? oldBooking.pandit;
      _localBookings[index] = oldBooking.copyWith(
        pandit: newPandit,
        originalPandit: originalPandit,
        transferredToPandit: newPandit,
        transferReason: reason,
        isTransferred: true,
        status: BookingStatus.transferred,
      );
    }

    // 2. Update in Firestore
    final collection = _bookingsCollection;
    if (collection != null) {
      try {
        debugPrint('DEBUG: Transferring booking $bookingId to Pandit ${newPandit.name} in Firestore...');
        final docSnapshot = await collection.doc(bookingId).get();
        Pandit? origPandit;
        if (docSnapshot.exists && docSnapshot.data() != null) {
          final data = docSnapshot.data() as Map<String, dynamic>;
          if (data['pandit'] != null) {
            origPandit = Pandit.fromMap(data['pandit'] as Map<String, dynamic>);
          }
        }

        await collection.doc(bookingId).set({
          'pandit': newPandit.toMap(),
          'originalPandit': origPandit?.toMap() ?? newPandit.toMap(),
          'transferredToPandit': newPandit.toMap(),
          'transferReason': reason,
          'isTransferred': true,
          'status': BookingStatus.transferred.name,
        }, SetOptions(merge: true));
        debugPrint('DEBUG SUCCESS: Transferred booking $bookingId in Firestore.');
      } catch (e) {
        debugPrint('Error transferring booking in Firestore: $e');
      }
    }
  }

  Future<List<Booking>> getBookingsForUser(String userId) async {
    final collection = _bookingsCollection;
    if (collection == null) {
      return _localBookings.where((b) => b.client.id == userId).toList();
    }
    try {
      final snapshot = await collection
          .where('client.id', isEqualTo: userId)
          .get();

      final firestoreBookings = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return Booking.fromMap(data);
      }).toList();

      final map = <String, Booking>{};
      for (final b in firestoreBookings) {
        map[b.id] = b;
      }
      for (final b in _localBookings.where((lb) => lb.client.id == userId)) {
        map[b.id] = b;
      }
      return map.values.toList();
    } catch (e) {
      return _localBookings.where((b) => b.client.id == userId).toList();
    }
  }

  Future<List<Booking>> getBookingsForPandit(String panditId) async {
    final collection = _bookingsCollection;
    if (collection == null) {
      return _localBookings.where((lb) =>
          lb.pandit.id == panditId ||
          lb.originalPandit?.id == panditId ||
          lb.transferredToPandit?.id == panditId).toList();
    }
    try {
      final snapshot = await collection.get();
      final firestoreBookings = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return Booking.fromMap(data);
      }).where((b) =>
          b.pandit.id == panditId ||
          b.originalPandit?.id == panditId ||
          b.transferredToPandit?.id == panditId).toList();

      final map = <String, Booking>{};
      for (final b in firestoreBookings) {
        map[b.id] = b;
      }
      for (final b in _localBookings.where((lb) =>
          lb.pandit.id == panditId ||
          lb.originalPandit?.id == panditId ||
          lb.transferredToPandit?.id == panditId)) {
        map[b.id] = b;
      }
      return map.values.toList();
    } catch (e) {
      return _localBookings.where((b) =>
          b.pandit.id == panditId ||
          b.originalPandit?.id == panditId ||
          b.transferredToPandit?.id == panditId).toList();
    }
  }

  Future<List<Booking>> getAllBookings() async {
    final collection = _bookingsCollection;
    if (collection == null) {
      return List.from(_localBookings);
    }
    try {
      final snapshot = await collection.get();
      final firestoreBookings = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return Booking.fromMap(data);
      }).toList();

      final map = <String, Booking>{};
      for (final b in firestoreBookings) {
        map[b.id] = b;
      }
      for (final b in _localBookings) {
        map[b.id] = b;
      }
      return map.values.toList();
    } catch (e) {
      return List.from(_localBookings);
    }
  }
}

