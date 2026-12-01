import 'package:geolocator/geolocator.dart';

import 'weather.dart';

class LocationService {
  const LocationService();

  Future<City> getCurrentLocation() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const FormatException('Hãy bật dịch vụ vị trí trên thiết bị.');
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission != LocationPermission.whileInUse &&
        permission != LocationPermission.always) {
      throw const FormatException(
        'Chưa có quyền vị trí. Bạn có thể tìm theo tên thành phố.',
      );
    }

    const settings = LocationSettings(
      accuracy: LocationAccuracy.low,
      timeLimit: Duration(seconds: 12),
    );
    final position = await Geolocator.getCurrentPosition(
      locationSettings: settings,
    );
    return City(
      name: City.currentLocation,
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }
}
