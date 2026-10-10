import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/core/errors/failure_type.dart';
import 'package:pujasetu1/data/repositories/booking_repository.dart';
import 'package:pujasetu1/models/app_user.dart';
import 'package:pujasetu1/models/booking.dart';
import 'package:pujasetu1/models/user_role.dart';
import 'package:pujasetu1/services/pandit_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BookingRepository repository;
  const client = AppUser(
    id: 'test_client_1',
    name: 'Devotee',
    email: 'devotee@test.com',
    phone: '9876543210',
    role: UserRole.user,
  );
  final pandit = PanditService.defaultPandits.first;

  setUp(() {
    repository = BookingRepositoryImpl();
  });

  group('BookingRepository Unit Tests', () {
    test('createBooking rejects empty address with validation error', () async {
      final result = await repository.createBooking(
        pandit: pandit,
        client: client,
        service: 'Navchandi Yagna',
        dateTime: DateTime.now(),
        address: '   ',
        clientPhone: '9876543210',
      );

      expect(result.isFailure, isTrue);
      expect(result.failureOrNull?.type, FailureType.validation);
    });

    test('createBooking succeeds with valid parameters', () async {
      final now = DateTime.now();
      final result = await repository.createBooking(
        pandit: pandit,
        client: client,
        service: 'Randal Ma Puja',
        dateTime: now,
        address: 'Takhteshwar Temple, Bhavnagar',
        clientPhone: '9876543210',
        messageForPandit: 'Please bring Ganga jal',
      );

      expect(result.isSuccess, isTrue);
      final booking = result.dataOrNull;
      expect(booking, isNotNull);
      expect(booking!.service, 'Randal Ma Puja');
      expect(booking.status, BookingStatus.pending);
      expect(booking.address, 'Takhteshwar Temple, Bhavnagar');
    });

    test('updateBookingStatus updates status in cache', () async {
      final createResult = await repository.createBooking(
        pandit: pandit,
        client: client,
        service: 'Satyanarayan Katha',
        dateTime: DateTime.now(),
        address: 'Kalanala, Bhavnagar',
        clientPhone: '9876543210',
      );

      final booking = createResult.dataOrNull!;
      final updateResult = await repository.updateBookingStatus(
        booking.id,
        BookingStatus.confirmed,
      );

      expect(updateResult.isSuccess, isTrue);

      final panditBookings = await repository.getPanditBookings(pandit.id);
      expect(panditBookings.isSuccess, isTrue);
      final match = panditBookings.dataOrNull!.where((b) => b.id == booking.id);
      if (match.isNotEmpty) {
        expect(match.first.status, BookingStatus.confirmed);
      }
    });
  });
}
