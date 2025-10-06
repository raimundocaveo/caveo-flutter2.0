import 'package:result_dart/result_dart.dart';

import '../entity/location.dart';

abstract interface class GetGeolocationService {
  AsyncResult<Location> getGeolocation();
}
