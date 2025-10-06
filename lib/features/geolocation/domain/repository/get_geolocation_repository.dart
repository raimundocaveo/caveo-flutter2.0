import 'package:result_dart/result_dart.dart';

import '../entity/location.dart';

abstract interface class GetGeolocationRepository {
  AsyncResult<Location> getGeolocation();
}
