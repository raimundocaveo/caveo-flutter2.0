import 'package:result_dart/result_dart.dart';

import '../data/models/user_coordinates.dart';

abstract interface class GeolocationService {
  AsyncResult<UserCoordinates> getUserCoordinates();
}
