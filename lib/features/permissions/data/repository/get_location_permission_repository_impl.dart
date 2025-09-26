import 'package:result_dart/result_dart.dart';

abstract interface class GetLocationPermissionRepository {
  AsyncResult<Unit> getLocationPermission();
}
