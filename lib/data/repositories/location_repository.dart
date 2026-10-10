import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/errors/app_failure.dart';
import '../../core/errors/failure_type.dart';
import '../../core/errors/result.dart';
import '../../models/pandit.dart';
import '../../models/pandit_distance_match.dart';
import '../../services/location_service.dart';

abstract class LocationRepository {
  Future<Result<LocationAccessStatus>> checkPermission();
  Future<Result<Position>> getCurrentPosition();
  Future<Result<String>> reverseGeocode(double lat, double lng);
  Result<List<PanditDistanceMatch>> findNearbyPandits({
    required double devoteeLat,
    required double devoteeLng,
    required List<Pandit> allPandits,
    double? radiusKm,
    String? selectedSpecialization,
  });
}

class LocationRepositoryImpl implements LocationRepository {
  final LocationService _service;

  LocationRepositoryImpl([LocationService? service])
      : _service = service ?? LocationService();

  @override
  Future<Result<LocationAccessStatus>> checkPermission() async {
    try {
      final status = await _service.checkLocationPermission();
      return Result.success(status);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Error verifying GPS location permissions.',
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<Position>> getCurrentPosition() async {
    try {
      final position = await _service.getCurrentPosition();
      if (position != null) {
        return Result.success(position);
      }
      return Result.failure(
        AppFailure(
          message:
              'Could not determine GPS coordinates. Please ensure location services are enabled on your device.',
          type: FailureType.validation,
        ),
      );
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to access current location.',
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<String>> reverseGeocode(double lat, double lng) async {
    try {
      final address = await _service.reverseGeocode(lat, lng);
      return Result.success(address);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Unable to resolve street address from coordinates.',
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Result<List<PanditDistanceMatch>> findNearbyPandits({
    required double devoteeLat,
    required double devoteeLng,
    required List<Pandit> allPandits,
    double? radiusKm,
    String? selectedSpecialization,
  }) {
    try {
      final list = _service.findNearbyPandits(
        devoteeLat: devoteeLat,
        devoteeLng: devoteeLng,
        allPandits: allPandits,
        radiusKm: radiusKm,
        selectedSpecialization: selectedSpecialization,
      );
      return Result.success(list);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to compute distance and rank nearby Pandits.',
          technicalDetails: e.toString(),
        ),
      );
    }
  }
}

final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  return LocationRepositoryImpl();
});
