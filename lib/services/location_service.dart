import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../core/config/app_config.dart';
import '../models/pandit.dart';
import '../models/pandit_distance_match.dart';

/// Status of location permission and hardware GPS readiness
enum LocationAccessStatus {
  granted,
  denied,
  deniedForever,
  serviceDisabled,
}

/// Geolocation and proximity matching service for PujaSetu
class LocationService {
  final http.Client? _customHttpClient;

  LocationService({http.Client? httpClient}) : _customHttpClient = httpClient;

  /// Check GPS service and request location permission if needed
  Future<LocationAccessStatus> checkLocationPermission() async {
    try {
      final isServiceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!isServiceEnabled) {
        return LocationAccessStatus.serviceDisabled;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return LocationAccessStatus.denied;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return LocationAccessStatus.deniedForever;
      }

      return LocationAccessStatus.granted;
    } catch (_) {
      return LocationAccessStatus.denied;
    }
  }

  /// Fetch current GPS coordinates of the devotee
  Future<Position?> getCurrentPosition() async {
    final status = await checkLocationPermission();
    if (status != LocationAccessStatus.granted) {
      return null;
    }

    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      debugPrint('Error getting position via Geolocator: $e');
      // Try last known position as fallback
      try {
        return await Geolocator.getLastKnownPosition();
      } catch (_) {
        return null;
      }
    }
  }

  /// Calculates geodesic distance between two coordinate pairs using Haversine formula
  double calculateDistanceKm(double lat1, double lon1, double lat2, double lon2) {
    const double earthRadiusKm = 6371.0;
    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadiusKm * c;
  }

  double _degreesToRadians(double degrees) => degrees * (pi / 180.0);

  /// Find and rank Pandits based on Devotee's location, verification, and rating
  List<PanditDistanceMatch> findNearbyPandits({
    required double devoteeLat,
    required double devoteeLng,
    required List<Pandit> allPandits,
    double? radiusKm,
    String? selectedSpecialization,
    bool onlyVerified = true,
    bool onlyAvailable = true,
  }) {
    final searchRadius = radiusKm ?? AppConfig.defaultSearchRadiusKm;
    final List<PanditDistanceMatch> matched = [];

    for (final pandit in allPandits) {
      // 1. Strict validation checks
      if (!pandit.isActive) continue;
      if (onlyVerified && !pandit.isVerified) continue;
      if (onlyAvailable && !pandit.isAvailable) continue;

      // Coordinate fallback for demo/seed data if Pandit has null coordinates
      final pLat = pandit.latitude ?? 21.7645;
      final pLng = pandit.longitude ?? 72.1519;

      // 2. Accurate Distance calculation
      final distanceKm = calculateDistanceKm(devoteeLat, devoteeLng, pLat, pLng);
      final distanceMeters = distanceKm * 1000.0;
      final isWithinRadius = distanceKm <= searchRadius;
      if (!isWithinRadius) continue;

      // 3. Estimated travel time (based on average 30 km/h city travel)
      final estimatedMins = max(5, (distanceKm / 30.0 * 60).round());

      // 4. Specialization match
      final isSpecializationMatched = selectedSpecialization != null &&
          pandit.services.any(
            (s) => s.toLowerCase().contains(selectedSpecialization.toLowerCase()),
          );

      // 5. Multi-factor priority score calculation
      final score = PanditDistanceMatch.calculatePriorityScore(
        distanceKm: distanceKm,
        searchRadiusKm: searchRadius,
        isVerified: pandit.isVerified,
        isAvailable: pandit.isAvailable,
        rating: pandit.rating,
        experienceYears: pandit.experienceYears,
        isSpecializationMatched: isSpecializationMatched,
      );

      matched.add(
        PanditDistanceMatch(
          pandit: pandit,
          distanceKm: (distanceKm * 10).round() / 10.0,
          distanceMeters: distanceMeters,
          estimatedTravelMinutes: estimatedMins,
          priorityScore: score,
          isWithinRadius: isWithinRadius,
        ),
      );
    }

    // 6. Priority Ranking: Sort descending by score (closer, verified, top-rated first)
    matched.sort((a, b) => b.priorityScore.compareTo(a.priorityScore));
    return matched;
  }

  /// Reverse geocode Lat/Lng into a human-readable city/address string
  Future<String> reverseGeocode(double lat, double lng) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final parts = [
          if (place.subLocality != null && place.subLocality!.isNotEmpty) place.subLocality!,
          if (place.locality != null && place.locality!.isNotEmpty) place.locality!,
          if (place.administrativeArea != null && place.administrativeArea!.isNotEmpty)
            place.administrativeArea!,
        ];
        if (parts.isNotEmpty) return parts.join(', ');
      }
    } catch (_) {}

    // Fallback using OpenStreetMap Nominatim HTTP geocoding
    try {
      final client = _customHttpClient ?? http.Client();
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?lat=$lat&lon=$lng&format=json',
      );
      final response = await client.get(url, headers: {'User-Agent': 'PujaSetuApp/1.0'});
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data != null && data['display_name'] != null) {
          return data['display_name'] as String;
        }
      }
    } catch (_) {}

    return 'Lat: ${lat.toStringAsFixed(4)}, Lng: ${lng.toStringAsFixed(4)}';
  }
}
