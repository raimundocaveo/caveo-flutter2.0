import 'package:result_dart/result_dart.dart';

abstract interface class GetLocationPermissionGateway {
  AsyncResult<Unit> getLocationPermission();
}
