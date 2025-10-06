import 'package:result_dart/result_dart.dart';

abstract interface class GetActivityPermissionUseCase {
  AsyncResult<bool> getActivityPermission();
}
