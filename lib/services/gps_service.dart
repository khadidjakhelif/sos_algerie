import 'package:geolocator/geolocator.dart';

class GPSService {
  static Future<String> getLocation() async {
    await Geolocator.requestPermission();

    final pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    return "https://maps.google.com/?q=${pos.latitude},${pos.longitude}";
  }
}
