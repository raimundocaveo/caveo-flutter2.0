import 'package:result_dart/result_dart.dart';

abstract interface class GetLocationPermissionUseCase {
  AsyncResult<bool> getLocationPermission();
}
