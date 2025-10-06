import 'package:geolocator/geolocator.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/entity/location.dart';
import '../../domain/services/get_geolocation_service.dart';

class GeolocatorServiceImpl implements GetGeolocationService {
  @override
  AsyncResult<Location> getGeolocation() async {
    final position = await Geolocator.getCurrentPosition();
    final latitude = position.latitude;
    final longitude = position.longitude;

    return Success(Location(latitude: latitude, longitude: longitude));
  }
}
