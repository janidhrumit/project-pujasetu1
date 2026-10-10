import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/app_config.dart';
import '../../../data/repositories/location_repository.dart';
import '../../../models/pandit_distance_match.dart';
import '../../../services/location_service.dart';
import '../../../services/pandit_service.dart';

class NearbyPanditsState {
  final double devoteeLat;
  final double devoteeLng;
  final String devoteeAddress;
  final double radiusKm;
  final String? selectedSpecialization;
  final LocationAccessStatus accessStatus;
  final bool isLoading;
  final String? errorMessage;
  final List<PanditDistanceMatch> matches;
  final bool isMapView;

  const NearbyPanditsState({
    this.devoteeLat = 21.7645, // Bhavnagar Center
    this.devoteeLng = 72.1519,
    this.devoteeAddress = 'Detecting current GPS location...',
    this.radiusKm = AppConfig.defaultSearchRadiusKm,
    this.selectedSpecialization,
    this.accessStatus = LocationAccessStatus.granted,
    this.isLoading = false,
    this.errorMessage,
    this.matches = const [],
    this.isMapView = false,
  });

  NearbyPanditsState copyWith({
    double? devoteeLat,
    double? devoteeLng,
    String? devoteeAddress,
    double? radiusKm,
    String? selectedSpecialization,
    LocationAccessStatus? accessStatus,
    bool? isLoading,
    String? errorMessage,
    List<PanditDistanceMatch>? matches,
    bool? isMapView,
  }) {
    return NearbyPanditsState(
      devoteeLat: devoteeLat ?? this.devoteeLat,
      devoteeLng: devoteeLng ?? this.devoteeLng,
      devoteeAddress: devoteeAddress ?? this.devoteeAddress,
      radiusKm: radiusKm ?? this.radiusKm,
      selectedSpecialization: selectedSpecialization ?? this.selectedSpecialization,
      accessStatus: accessStatus ?? this.accessStatus,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      matches: matches ?? this.matches,
      isMapView: isMapView ?? this.isMapView,
    );
  }
}

class NearbyPanditsNotifier extends StateNotifier<NearbyPanditsState> {
  final LocationRepository _locationRepository;

  NearbyPanditsNotifier(this._locationRepository)
      : super(const NearbyPanditsState()) {
    detectLocationAndMatch();
  }

  Future<void> detectLocationAndMatch() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    // 1. Check permissions
    final permResult = await _locationRepository.checkPermission();
    if (permResult.isFailure || permResult.dataOrNull != LocationAccessStatus.granted) {
      final status = permResult.dataOrNull ?? LocationAccessStatus.denied;
      state = state.copyWith(
        accessStatus: status,
        isLoading: false,
        devoteeAddress: status == LocationAccessStatus.serviceDisabled
            ? 'GPS is disabled on this device'
            : 'Location permission denied (Using default area)',
      );
      _recalculateMatches();
      return;
    }

    // 2. Fetch position
    final posResult = await _locationRepository.getCurrentPosition();
    if (posResult.isSuccess && posResult.dataOrNull != null) {
      final pos = posResult.dataOrNull!;
      final addressRes = await _locationRepository.reverseGeocode(pos.latitude, pos.longitude);
      final address = addressRes.dataOrNull ?? 'Bhavnagar, Gujarat';

      state = state.copyWith(
        devoteeLat: pos.latitude,
        devoteeLng: pos.longitude,
        devoteeAddress: address,
        accessStatus: LocationAccessStatus.granted,
        isLoading: false,
      );
    } else {
      state = state.copyWith(
        isLoading: false,
        devoteeAddress: 'Bhavnagar, Gujarat (Default Location)',
      );
    }

    _recalculateMatches();
  }

  void setRadius(double radiusKm) {
    state = state.copyWith(radiusKm: radiusKm);
    _recalculateMatches();
  }

  void setSpecialization(String? spec) {
    state = state.copyWith(selectedSpecialization: spec);
    _recalculateMatches();
  }

  void toggleViewMode() {
    state = state.copyWith(isMapView: !state.isMapView);
  }

  void setManualLocation(double lat, double lng, String address) {
    state = state.copyWith(
      devoteeLat: lat,
      devoteeLng: lng,
      devoteeAddress: address,
    );
    _recalculateMatches();
  }

  void _recalculateMatches() {
    final allPandits = PanditService.defaultPandits;
    final result = _locationRepository.findNearbyPandits(
      devoteeLat: state.devoteeLat,
      devoteeLng: state.devoteeLng,
      allPandits: allPandits,
      radiusKm: state.radiusKm,
      selectedSpecialization: state.selectedSpecialization,
    );

    if (result.isSuccess) {
      state = state.copyWith(matches: result.dataOrNull ?? []);
    }
  }
}

final nearbyPanditsProvider =
    StateNotifierProvider<NearbyPanditsNotifier, NearbyPanditsState>((ref) {
  final repo = ref.watch(locationRepositoryProvider);
  return NearbyPanditsNotifier(repo);
});
