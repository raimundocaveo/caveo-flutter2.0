import 'package:result_dart/result_dart.dart';

import '../../domain/entity/location.dart';

abstract interface class GetGeolocationRepository {
  AsyncResult<Location> getGeolocation();
}
