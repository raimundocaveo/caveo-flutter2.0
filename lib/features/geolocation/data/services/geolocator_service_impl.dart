import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../support/utils/simulator_detector.dart';
import '../../domain/entity/location.dart';
import '../../domain/services/get_geolocation_service.dart';

class GeolocatorServiceImpl implements GetGeolocationService {
  @override
  AsyncResult<Location> getGeolocation() async {
    final isSimulator = await SimulatorDetector.isSimulator;

    if (isSimulator) {
      return Success(Location(latitude: 0, longitude: 0));
    }

    final position = await Geolocator.getCurrentPosition();

    final latitude = position.latitude;
    
    final longitude = position.longitude;

    return Success(Location(latitude: latitude, longitude: longitude));
  }
}
