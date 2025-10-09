import '../entity/permission_status_entity.dart';

abstract interface class GetActivityPermissionStatusService {
  Future<PermissionEntity> getActivityPermissionStatus();
}
