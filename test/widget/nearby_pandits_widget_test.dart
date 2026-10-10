import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/data/repositories/location_repository.dart';
import 'package:pujasetu1/features/location/presentation/nearby_pandits_screen.dart';
import 'package:pujasetu1/features/location/providers/nearby_pandits_provider.dart';
import 'package:pujasetu1/models/pandit.dart';
import 'package:pujasetu1/models/pandit_distance_match.dart';
import 'package:pujasetu1/services/location_service.dart';

void main() {
  testWidgets('NearbyPanditsScreen renders GPS header, radius chips, and pandit cards', (WidgetTester tester) async {
    final sampleMatch = PanditDistanceMatch(
      pandit: Pandit(
        id: 'p1',
        name: 'Pandit Ramesh Shastri',
        phone: '+919876543210',
        photoAsset: 'assets/images/pandit1.png',
        bio: 'Senior Acharya with 12+ years of Vedic rituals',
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
      distanceKm: 2.4,
      distanceMeters: 2400.0,
      estimatedTravelMinutes: 15,
      priorityScore: 88.5,
      isWithinRadius: true,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          nearbyPanditsProvider.overrideWith((ref) {
            final repo = LocationRepositoryImpl(LocationService());
            final notifier = NearbyPanditsNotifier(repo);
            notifier.state = NearbyPanditsState(
              isLoading: false,
              accessStatus: LocationAccessStatus.granted,
              devoteeLat: 21.7645,
              devoteeLng: 72.1519,
              devoteeAddress: 'Bhavnagar, Gujarat',
              radiusKm: 15.0,
              matches: [sampleMatch],
              isMapView: false,
            );
            return notifier;
          }),
        ],
        child: const MaterialApp(
          home: NearbyPanditsScreen(),
        ),
      ),
    );

    await tester.pump();

    // Verify Title
    expect(find.text('Nearby Vedic Pandits'), findsOneWidget);

    // Verify GPS Header & address
    expect(find.text('Bhavnagar, Gujarat'), findsOneWidget);

    // Verify Radius filter chips (5 KM, 10 KM, 15 KM, 25 KM)
    expect(find.text('15 KM'), findsOneWidget);
    expect(find.text('10 KM'), findsOneWidget);

    // Verify Pandit card contents
    expect(find.text('Pandit Ramesh Shastri'), findsOneWidget);
    expect(find.textContaining('2.4 km away'), findsOneWidget);

    // Verify Action buttons
    expect(find.text('Book Now 🙏'), findsOneWidget);
    expect(find.text('View Profile'), findsOneWidget);
  });
}
