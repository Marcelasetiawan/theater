import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<String> getCurrentCity() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return "Location service disabled";
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return "Location permission denied";
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return "Location permission permanently denied";
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );

      return await _getCityNameFromCoordinates(
        position.latitude, 
        position.longitude
      );
    } catch (e) {
      return "Unable to get location";
    }
  }

  static Future<String> _getCityNameFromCoordinates(double lat, double lng) async {
    await Future.delayed(Duration(seconds: 1));
    
    if (lat > -6.8 && lat < -5.8 && lng > 106.4 && lng < 107.2) {
      return "Jakarta";
    } else if (lat > -7.2 && lat < -6.7 && lng > 107.3 && lng < 108.0) {
      return "Bandung";
    } else if (lat > -7.6 && lat < -7.0 && lng > 112.5 && lng < 113.0) {
      return "Surabaya";
    } else {
      return "Unknown City";
    }
  }
}