import 'dart:math';

/// Straight-line (Haversine) distance calculation in kilometers.
/// Note: Straight-line distance is NOT actual driving distance.
class DistanceUtils {
  static const double _earthRadiusKm = 6371.0;

  static double straightLineKm({
    required double lat1,
    required double lon1,
    required double lat2,
    required double lon2,
  }) {
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) *
            cos(_toRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return _earthRadiusKm * c;
  }

  static double _toRadians(double deg) => deg * (pi / 180.0);
}
