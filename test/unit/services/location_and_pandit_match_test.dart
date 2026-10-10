import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/models/pandit.dart';
import 'package:pujasetu1/models/pandit_distance_match.dart';
import 'package:pujasetu1/services/location_service.dart';

void main() {
  group('Location & Pandit Distance Matching Tests', () {
    late LocationService locationService;

    setUp(() {
      locationService = LocationService();
    });

    test('Haversine distance calculation is accurate', () {
      final distance = locationService.calculateDistanceKm(
        21.7645,
        72.1519,
        21.7044,
        71.9619,
      );

      expect(distance, greaterThan(18.0));
      expect(distance, lessThan(22.0));
    });

    test('Nearby Pandit filtering only includes verified, active, available pandits within radius', () {
      const devoteeLat = 21.7645;
      const devoteeLng = 72.1519;

      final testPandits = [
        // Within 5km, verified, active, available -> SHOULD MATCH
        Pandit(
          id: 'p_near',
          name: 'Pandit Ramesh Shastri',
          phone: '+919876543210',
          photoAsset: 'assets/images/pandit1.png',
          bio: 'Vedic Acharya',
          languages: ['Hindi', 'Gujarati', 'Sanskrit'],
          services: ['Satyanarayan Puja', 'Ganesh Puja'],
          tags: ['Vedic', 'Experienced'],
          experienceYears: 12,
          rating: 4.8,
          isVerified: true,
          isActive: true,
          isAvailable: true,
          latitude: 21.7680,
          longitude: 72.1550,
          locationAddress: 'Bhavnagar Center',
        ),
        // Within 5km, but NOT verified -> SHOULD BE EXCLUDED
        Pandit(
          id: 'p_unverified',
          name: 'Unverified Person',
          phone: '+919876543211',
          photoAsset: 'assets/images/pandit2.png',
          bio: 'Bio',
          languages: ['Hindi'],
          services: ['Havan'],
          tags: ['Novice'],
          isVerified: false,
          isActive: true,
          isAvailable: true,
          latitude: 21.7680,
          longitude: 72.1550,
        ),
        // Within 5km, verified, but NOT available -> SHOULD BE EXCLUDED
        Pandit(
          id: 'p_busy',
          name: 'Pandit Busy',
          phone: '+919876543212',
          photoAsset: 'assets/images/pandit3.png',
          bio: 'Bio',
          languages: ['Hindi'],
          services: ['Navgraha'],
          tags: ['Vedic'],
          isVerified: true,
          isActive: true,
          isAvailable: false,
          latitude: 21.7680,
          longitude: 72.1550,
        ),
        // Far away (> 50km) -> SHOULD BE EXCLUDED by 15km radius
        Pandit(
          id: 'p_far',
          name: 'Pandit Far Away',
          phone: '+919876543213',
          photoAsset: 'assets/images/pandit1.png',
          bio: 'Bio',
          languages: ['Hindi'],
          services: ['Ganesh Puja'],
          tags: ['Vedic'],
          isVerified: true,
          isActive: true,
          isAvailable: true,
          latitude: 23.0225, // Ahmedabad
          longitude: 72.5714,
        ),
      ];

      final matches = locationService.findNearbyPandits(
        devoteeLat: devoteeLat,
        devoteeLng: devoteeLng,
        allPandits: testPandits,
        radiusKm: 15.0,
      );

      expect(matches.length, 1);
      expect(matches.first.pandit.id, 'p_near');
      expect(matches.first.distanceKm, lessThan(2.0));
      expect(matches.first.isWithinRadius, isTrue);
      expect(matches.first.formattedDistance, contains('away'));
    });

    test('Priority score properly balances distance, verification, rating and specialization', () {
      final scoreA = PanditDistanceMatch.calculatePriorityScore(
        distanceKm: 2.0,
        searchRadiusKm: 15.0,
        isVerified: true,
        isAvailable: true,
        rating: 4.5,
        experienceYears: 10,
        isSpecializationMatched: true,
      );

      final scoreB = PanditDistanceMatch.calculatePriorityScore(
        distanceKm: 14.0,
        searchRadiusKm: 15.0,
        isVerified: true,
        isAvailable: true,
        rating: 4.9,
        experienceYears: 15,
        isSpecializationMatched: false,
      );

      // Closer pandit with matching puja specialization must have higher priority score
      expect(scoreA, greaterThan(scoreB));
    });
  });
}
