import '../entity/permission_status_entity.dart';

abstract interface class GetLocationPermissionStatusService {
  Future<PermissionEntity> getLocationPermissionStatus();
}
