import 'package:geolocator/geolocator.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/entity/location.dart';
import '../../domain/repository/get_geolocation_repository.dart';

class GeolocatorRepositoryImpl implements GetGeolocationRepository {
  @override
  AsyncResult<Location> getGeolocation() async {
    final position = await Geolocator.getCurrentPosition();
    final latitude = position.latitude;
    final longitude = position.longitude;

    return Success(Location(latitude: latitude, longitude: longitude));
  }
}
