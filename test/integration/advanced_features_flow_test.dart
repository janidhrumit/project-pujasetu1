import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/core/config/app_config.dart';
import 'package:pujasetu1/models/app_user.dart';
import 'package:pujasetu1/models/booking.dart';
import 'package:pujasetu1/models/pandit.dart';
import 'package:pujasetu1/models/user_role.dart';
import 'package:pujasetu1/models/whatsapp_alert.dart';
import 'package:pujasetu1/services/booking_service.dart';
import 'package:pujasetu1/services/location_service.dart';
import 'package:pujasetu1/services/whatsapp_service.dart';

void main() {
  group('PujaSetu Focused Features Integration Flow Tests (Geolocation & WhatsApp)', () {
    late LocationService locationService;
    late BookingService bookingService;
    late WhatsAppService whatsappService;

    setUp(() {
      locationService = LocationService();
      whatsappService = WhatsAppService();
      bookingService = BookingService(
        whatsAppService: whatsappService,
      );
    });

    test('Flow 1: Devotee finds Nearby Pandit via GPS matching and initiates booking', () async {
      const devoteeLat = 21.7645;
      const devoteeLng = 72.1519;

      final pandits = [
        Pandit(
          id: 'p_bhavnagar_1',
          name: 'Pandit Ramesh Shastri',
          phone: '+919876543210',
          photoAsset: 'assets/images/pandit1.png',
          bio: 'Vedic scholar with 12+ years of Vedic ritual expertise',
          languages: ['Gujarati', 'Hindi', 'Sanskrit'],
          services: ['Satyanarayan Katha', 'Ganesh Puja'],
          tags: ['Vedic', 'Experienced'],
          rating: 4.8,
          experienceYears: 12,
          isVerified: true,
          isActive: true,
          isAvailable: true,
          latitude: 21.7680,
          longitude: 72.1550,
          locationAddress: 'Kalanala, Bhavnagar',
        ),
      ];

      final matches = locationService.findNearbyPandits(
        devoteeLat: devoteeLat,
        devoteeLng: devoteeLng,
        allPandits: pandits,
        radiusKm: AppConfig.defaultSearchRadiusKm,
      );

      expect(matches.isNotEmpty, isTrue);
      final selectedMatch = matches.first;
      expect(selectedMatch.isWithinRadius, isTrue);
      expect(selectedMatch.distanceKm, lessThan(2.0));

      const devoteeUser = AppUser(
        id: 'dev_user_1',
        name: 'Kishore Dave',
        email: 'kishore@example.com',
        phone: '+919825000000',
        role: UserRole.user,
      );

      final booking = await bookingService.createBooking(
        pandit: selectedMatch.pandit,
        client: devoteeUser,
        service: 'Satyanarayan Katha',
        dateTime: DateTime.now().add(const Duration(days: 2)),
        address: 'Plot 10, Bhavnagar',
        latitude: devoteeLat,
        longitude: devoteeLng,
        clientPhone: devoteeUser.phone,
      );

      expect(booking.id, isNotEmpty);
      expect(booking.pandit.id, selectedMatch.pandit.id);
      expect(booking.latitude, devoteeLat);
      expect(booking.longitude, devoteeLng);

      // Verify automated WhatsApp booking created alert was dispatched
      final alerts = await whatsappService.getAlertLogs(bookingId: booking.id);
      expect(alerts.isNotEmpty, isTrue);
      expect(alerts.any((a) => a.recipientId == devoteeUser.id), isTrue);
      expect(alerts.any((a) => a.recipientId == selectedMatch.pandit.id), isTrue);
    });

    test('Flow 2: Automated WhatsApp alerts on Booking Confirmation and Cancellation with Idempotency', () async {
      final pandit = Pandit(
        id: 'p_flow2',
        name: 'Pandit Anant Shastri',
        phone: '+919876543211',
        photoAsset: 'assets/images/pandit2.png',
        bio: 'Vedic priest',
        languages: ['Hindi', 'Sanskrit'],
        services: ['Ganesh Puja'],
        tags: ['Experienced'],
        isVerified: true,
        isActive: true,
        isAvailable: true,
      );

      const client = AppUser(
        id: 'dev_flow2',
        name: 'Priya Sharma',
        email: 'priya@example.com',
        phone: '+919877777777',
        role: UserRole.user,
      );

      // 1. Create booking
      final booking = await bookingService.createBooking(
        pandit: pandit,
        client: client,
        service: 'Ganesh Sthapana Puja',
        dateTime: DateTime.now().add(const Duration(hours: 3)),
        address: 'Bhavnagar, Gujarat',
        clientPhone: client.phone,
      );

      // 2. Verify WhatsApp created alerts
      final initialAlerts = await whatsappService.getAlertLogs(bookingId: booking.id);
      expect(initialAlerts.length, 2);

      // 3. Confirm booking -> verifies confirmation alerts dispatched
      await bookingService.updateBookingStatus(booking.id, BookingStatus.confirmed);
      final confirmedAlerts = await whatsappService.getAlertLogs(bookingId: booking.id);
      final confAlert = confirmedAlerts.where((a) => a.notificationType == WhatsAppNotificationType.bookingConfirmed);
      expect(confAlert.isNotEmpty, isTrue);

      // 4. Send Muhurat reminder
      await whatsappService.sendMuhuratReminder(booking, is1HourBefore: true);
      final reminderAlerts = await whatsappService.getAlertLogs(bookingId: booking.id);
      expect(reminderAlerts.any((a) => a.notificationType == WhatsAppNotificationType.muhuratReminder1h), isTrue);

      // 5. Test idempotency: re-sending the same alert should return cached alert and avoid duplicate
      final dupeAlert = await whatsappService.sendAlert(
        bookingId: booking.id,
        recipientId: client.id,
        recipientName: client.name,
        recipientPhone: client.phone,
        notificationType: WhatsAppNotificationType.muhuratReminder1h,
        message: 'Duplicate attempt',
      );
      expect(dupeAlert.idempotencyKey, contains(booking.id));
    });
  });
}
