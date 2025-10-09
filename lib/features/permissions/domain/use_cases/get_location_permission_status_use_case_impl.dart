import '../entity/permission_status_entity.dart';
import '../services/get_location_permission_status_service.dart';
import 'get_location_permission_status_use_case.dart';

class GetLocationPermissionStatusUseCaseImpl implements GetLocationPermissionStatusUseCase {
  final GetLocationPermissionStatusService service;

  GetLocationPermissionStatusUseCaseImpl({
    required this.service,
  });

  @override
  Future<PermissionEntity> getLocationPermissionStatus() async {
    return await service.getLocationPermissionStatus();
  }
}
