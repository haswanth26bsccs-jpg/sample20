import 'package:geolocator/geolocator.dart';

class LocationResult {
  final double? latitude;
  final double? longitude;
  final String label;
  final String? error;

  const LocationResult({
    this.latitude,
    this.longitude,
    required this.label,
    this.error,
  });

  bool get hasCoordinates => latitude != null && longitude != null;
}

class LocationService {
  Future<LocationResult> getCurrentForegroundLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const LocationResult(
          label: 'Location services disabled',
          error: 'GPS/location services are turned off. Enter your city or district manually.',
        );
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return const LocationResult(
          label: 'Location permission denied',
          error: 'Location permission was denied. You can still search rescuers manually by city or district.',
        );
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 8),
        ),
      );
      return LocationResult(
        latitude: pos.latitude,
        longitude: pos.longitude,
        label:
            '${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)}',
      );
    } catch (e) {
      return LocationResult(
        label: 'Location unavailable',
        error: 'Unable to determine GPS location ($e). Use manual search instead.',
      );
    }
  }
}
