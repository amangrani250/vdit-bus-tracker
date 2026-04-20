import 'dart:async';
import 'package:geolocator/geolocator.dart';
import '../core/constants/app_constants.dart';
import '../core/errors/app_exception.dart';

class LocationService {
  static const LocationSettings _locationSettings = LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10,
    timeLimit: null,
  );

  Future<bool> checkAndRequestPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const AppLocationException(
        message: 'Location services are disabled. Please enable them.',
      );
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw const AppLocationException(
          message: 'Location permission denied.',
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw const AppLocationException(
        message: 'Location permission permanently denied. Enable in settings.',
      );
    }

    return true;
  }

  Future<Position> getCurrentPosition() async {
    try {
      await checkAndRequestPermission();
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: AppConstants.locationTimeout,
      );
    } on TimeoutException {
      throw const AppLocationException(
        message: 'Location request timed out. Check GPS signal.',
      );
    } catch (e) {
      if (e is AppLocationException) rethrow;
      throw AppLocationException(message: e.toString());
    }
  }

  Stream<Position> getPositionStream() {
    return Geolocator.getPositionStream(
      locationSettings: AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
        intervalDuration: const Duration(
          milliseconds: AppConstants.locationUpdateInterval,
        ),
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationText: 'Bus location is being tracked',
          notificationTitle: 'Campus Bus - Tracking Active',
          enableWakeLock: true,
          notificationIcon: AndroidResource(
            name: 'ic_bus_notification',
            defType: 'drawable',
          ),
        ),
      ),
    );
  }

  double calculateDistance({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    return Geolocator.distanceBetween(startLat, startLng, endLat, endLng);
  }

  double calculateBearing({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    return Geolocator.bearingBetween(startLat, startLng, endLat, endLng);
  }

  static Future<bool> isLocationEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }
}
