import 'package:result_dart/result_dart.dart';

abstract interface class GetActivityPermissionRepository {
  AsyncResult<bool> getActivityPermission();
}
