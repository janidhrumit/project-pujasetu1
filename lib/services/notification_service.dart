import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_notification.dart';

class NotificationService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static CollectionReference get _notificationsCollection =>
      _firestore.collection('notifications');

  // In-memory notifications fallback cache with seed notifications for demo
  static final List<AppNotification> _notifications = [
    AppNotification(
      id: 'notif_1',
      recipientId: '2',
      title: 'Booking Confirmed! 🙏',
      body: 'Your Shri Satyanarayan Puja booking with Pandit Yogeshbhai Jani is confirmed.',
      type: 'booking',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
    ),
    AppNotification(
      id: 'notif_2',
      recipientId: '2',
      title: 'Dakshina Payment Successful',
      body: 'Dakshina of ₹2,100 was successfully offered via Google Pay (UPI).',
      type: 'payment',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      isRead: true,
    ),
    AppNotification(
      id: 'notif_3',
      recipientId: 'p1',
      title: 'New Puja Request!',
      body: 'Devotee Dhrumit Jani booked Shri Satyanarayan Puja for 15th Aug.',
      type: 'booking',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      isRead: false,
    ),
    AppNotification(
      id: 'notif_4',
      recipientId: 'p1',
      title: 'Dakshina Received! 💰',
      body: 'Received ₹2,100 Dakshina from Dhrumit Jani via UPI.',
      type: 'payment',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
    ),
  ];

  /// Add a new notification
  static Future<void> addNotification({
    required String recipientId,
    required String title,
    required String body,
    required String type,
    String? payload,
  }) async {
    final notifId = 'notif_${Random().nextInt(900000) + 100000}';
    final notif = AppNotification(
      id: notifId,
      recipientId: recipientId,
      title: title,
      body: body,
      type: type,
      timestamp: DateTime.now(),
      isRead: false,
      payload: payload,
    );

    _notifications.insert(0, notif);

    try {
      await _notificationsCollection.doc(notifId).set(notif.toMap());
    } catch (_) {
      // Offline fallback
    }
  }

  /// Trigger notification to Pandit on booking
  Future<void> sendBookingNotificationToPandit({
    required String panditId,
    required String title,
    required String body,
    String? bookingId,
  }) async {
    await addNotification(
      recipientId: panditId,
      title: title,
      body: body,
      type: 'booking',
      payload: bookingId,
    );
  }

  /// Trigger notification to User on booking confirmation
  Future<void> sendBookingConfirmationToUser({
    required String userId,
    required String title,
    required String body,
    String? bookingId,
  }) async {
    await addNotification(
      recipientId: userId,
      title: title,
      body: body,
      type: 'booking',
      payload: bookingId,
    );
  }

  /// Get all notifications for a recipient (User or Pandit)
  static Future<List<AppNotification>> getNotificationsForRecipient(String recipientId) async {
    try {
      final snapshot = await _notificationsCollection
          .where('recipientId', isEqualTo: recipientId)
          .get();

      if (snapshot.docs.isNotEmpty) {
        final list = snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return AppNotification.fromMap(data);
        }).toList();
        list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
        return list;
      }
    } catch (_) {
      // Fallback
    }

    final list = _notifications.where((n) => n.recipientId == recipientId).toList();
    list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return list;
  }

  /// Mark notification as read
  static Future<void> markAsRead(String notifId) async {
    final idx = _notifications.indexWhere((n) => n.id == notifId);
    if (idx != -1) {
      _notifications[idx] = _notifications[idx].copyWith(isRead: true);
    }
    try {
      await _notificationsCollection.doc(notifId).update({'isRead': true});
    } catch (_) {}
  }

  /// Mark all notifications as read for recipient
  static Future<void> markAllAsRead(String recipientId) async {
    for (int i = 0; i < _notifications.length; i++) {
      if (_notifications[i].recipientId == recipientId) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    }
    try {
      final snapshot = await _notificationsCollection
          .where('recipientId', isEqualTo: recipientId)
          .get();
      for (var doc in snapshot.docs) {
        await doc.reference.update({'isRead': true});
      }
    } catch (_) {}
  }

  /// Get unread notification count
  static int getUnreadCount(String recipientId) {
    return _notifications.where((n) => n.recipientId == recipientId && !n.isRead).length;
  }
}
