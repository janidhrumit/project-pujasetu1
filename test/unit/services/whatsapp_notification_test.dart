import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/models/app_user.dart';
import 'package:pujasetu1/models/booking.dart';
import 'package:pujasetu1/models/pandit.dart';
import 'package:pujasetu1/models/user_role.dart';
import 'package:pujasetu1/models/whatsapp_alert.dart';
import 'package:pujasetu1/services/whatsapp_service.dart';

void main() {
  group('WhatsApp Notification Service Tests', () {
    late WhatsAppService whatsappService;

    final testPandit = Pandit(
      id: 'p_101',
      name: 'Pandit Anant Shastri',
      phone: '+919876543210',
      photoAsset: 'assets/images/pandit1.png',
      bio: 'Vedic priest',
      languages: ['Hindi', 'Sanskrit'],
      services: ['Ganesh Puja'],
      tags: ['Experienced'],
      isVerified: true,
      isActive: true,
      isAvailable: true,
    );

    const testClient = AppUser(
      id: 'u_202',
      name: 'Amit Trivedi',
      email: 'amit@example.com',
      phone: '+919812345678',
      role: UserRole.user,
    );

    final testBooking = Booking(
      id: 'b_303',
      pandit: testPandit,
      client: testClient,
      service: 'Ganesh Sthapana Puja',
      dateTime: DateTime.now().add(const Duration(days: 1)),
      address: 'Plot 45, Vidyanagar, Bhavnagar',
      clientPhone: '+919812345678',
      status: BookingStatus.pending,
    );

    setUp(() {
      whatsappService = WhatsAppService();
    });

    test('sendBookingCreatedAlerts generates alerts for both Devotee and Pandit', () async {
      await whatsappService.sendBookingCreatedAlerts(testBooking);

      final logs = await whatsappService.getAlertLogs(bookingId: 'b_303');
      expect(logs.length, 2);

      final devoteeAlert = logs.firstWhere((a) => a.recipientId == testClient.id);
      final panditAlert = logs.firstWhere((a) => a.recipientId == testPandit.id);

      expect(devoteeAlert.notificationType, WhatsAppNotificationType.bookingCreated);
      expect(devoteeAlert.status, WhatsAppDeliveryStatus.delivered);
      expect(devoteeAlert.message, contains('has been successfully received'));

      expect(panditAlert.notificationType, WhatsAppNotificationType.bookingCreated);
      expect(panditAlert.status, WhatsAppDeliveryStatus.delivered);
      expect(panditAlert.message, contains('NEW booking request'));
    });

    test('Idempotency guard prevents duplicate alerts from being sent twice', () async {
      final alert1 = await whatsappService.sendAlert(
        bookingId: 'b_unique_99',
        recipientId: 'u_user',
        recipientName: 'Aarav',
        recipientPhone: '+919999988888',
        notificationType: WhatsAppNotificationType.bookingConfirmed,
        message: 'Your Puja is confirmed.',
      );

      final alert2 = await whatsappService.sendAlert(
        bookingId: 'b_unique_99',
        recipientId: 'u_user',
        recipientName: 'Aarav',
        recipientPhone: '+919999988888',
        notificationType: WhatsAppNotificationType.bookingConfirmed,
        message: 'Your Puja is confirmed.',
      );

      expect(alert1.id, alert2.id);
      expect(alert1.idempotencyKey, alert2.idempotencyKey);
    });

    test('Muhurat reminder formats auspicious timing and duration notice correctly', () async {
      await whatsappService.sendMuhuratReminder(testBooking, is1HourBefore: false);

      final logs = await whatsappService.getAlertLogs(bookingId: testBooking.id);
      final reminder = logs.firstWhere(
        (a) => a.notificationType == WhatsAppNotificationType.muhuratReminder24h,
      );

      expect(reminder.message, contains('Auspicious Muhurat Reminder'));
      expect(reminder.message, contains('24 HOUR'));
    });
  });
}
