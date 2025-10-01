import 'package:result_dart/result_dart.dart';

abstract interface class GetLocationPermissionStatusGateway {
  AsyncResult<bool> getLocationPermissionStatus();
}
