import 'package:result_dart/result_dart.dart';

abstract interface class GetActivityPermissionStatusGateway {
  AsyncResult<bool> getActivityPermissionStatus();
}
