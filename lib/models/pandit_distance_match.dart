import 'pandit.dart';

/// Represents a Pandit matched to a Devotee based on GPS geolocation,
/// distance calculation, verification status, and priority scoring.
class PanditDistanceMatch {
  final Pandit pandit;
  final double distanceKm;
  final double distanceMeters;
  final int estimatedTravelMinutes;
  final double priorityScore;
  final bool isWithinRadius;

  const PanditDistanceMatch({
    required this.pandit,
    required this.distanceKm,
    required this.distanceMeters,
    required this.estimatedTravelMinutes,
    required this.priorityScore,
    required this.isWithinRadius,
  });

  /// Formatted distance string (e.g., '2.4 km away' or '850 m away')
  String get formattedDistance {
    if (distanceKm < 1.0) {
      return '${distanceMeters.toStringAsFixed(0)} m away';
    }
    return '${distanceKm.toStringAsFixed(1)} km away';
  }

  /// Formatted travel time estimate
  String get formattedTravelTime {
    if (estimatedTravelMinutes <= 60) {
      return '~$estimatedTravelMinutes mins';
    }
    final hours = estimatedTravelMinutes ~/ 60;
    final mins = estimatedTravelMinutes % 60;
    return '~${hours}h ${mins}m';
  }

  /// Multi-factor Priority Ranking Formula:
  /// Considers: Distance, Verification, Availability, Rating, Experience, and Puja Specialization match.
  static double calculatePriorityScore({
    required double distanceKm,
    required double searchRadiusKm,
    required bool isVerified,
    required bool isAvailable,
    required double rating,
    required int experienceYears,
    bool isSpecializationMatched = false,
  }) {
    // 1. Distance score (40 points max): Closer distance gives higher score
    double distanceScore = 0.0;
    if (searchRadiusKm > 0) {
      final clampedDistance = distanceKm.clamp(0.0, searchRadiusKm);
      distanceScore = ((searchRadiusKm - clampedDistance) / searchRadiusKm) * 40.0;
    }

    // 2. Verification status (25 points bonus)
    final double verificationScore = isVerified ? 25.0 : 0.0;

    // 3. Availability status (15 points bonus)
    final double availabilityScore = isAvailable ? 15.0 : 0.0;

    // 4. Rating score (10 points max): 5-star gives 10
    final double ratingScore = (rating.clamp(1.0, 5.0) / 5.0) * 10.0;

    // 5. Experience score (5 points max)
    final double experienceScore = (experienceYears.clamp(0, 30) / 30.0) * 5.0;

    // 6. Specialization match bonus (5 points)
    final double specializationScore = isSpecializationMatched ? 5.0 : 0.0;

    return distanceScore +
        verificationScore +
        availabilityScore +
        ratingScore +
        experienceScore +
        specializationScore;
  }
}
