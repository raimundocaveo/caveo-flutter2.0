import '../entity/permission_status_entity.dart';

abstract interface class GetActivityPermissionStatusUseCase {
  Future<PermissionEntity> getActivityPermissionStatus();
}
