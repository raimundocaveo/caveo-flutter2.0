import 'package:geolocator/geolocator.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/entity/location.dart';
import 'get_latitude.dart';

class GeolocatorLocationRepositoryImpl implements GetLocationRepository {
  @override
  AsyncResult<Location> getLocation() async {
    final position = await Geolocator.getCurrentPosition();
    final latitude = position.latitude;
    final longitude = position.longitude;

    return Success(Location(latitude: latitude, longitude: longitude));
  }
}
