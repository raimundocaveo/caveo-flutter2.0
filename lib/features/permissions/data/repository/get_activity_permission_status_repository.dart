import 'package:result_dart/result_dart.dart';

abstract interface class GetActivityPermissionStatusRepository {
  AsyncResult<bool> getActivityPermissionStatus();
}
