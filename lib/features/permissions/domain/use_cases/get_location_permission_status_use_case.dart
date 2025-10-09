import '../entity/permission_status_entity.dart';

abstract interface class GetLocationPermissionStatusUseCase {
  Future<PermissionEntity> getLocationPermissionStatus();
}
