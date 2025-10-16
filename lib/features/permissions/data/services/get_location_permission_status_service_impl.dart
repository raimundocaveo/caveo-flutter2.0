import 'package:permission_handler/permission_handler.dart';

import '../../../../support/utils/simulator_detector.dart';
import '../../domain/entity/permission_status_entity.dart';
import '../../domain/services/get_location_permission_status_service.dart';

class GetLocationPermissionStatusServiceImpl
    implements GetLocationPermissionStatusService {
  @override
  Future<PermissionEntity> getLocationPermissionStatus() async {
    final isSimulator = await SimulatorDetector.isSimulator;

    if (isSimulator) {
      return PermissionEntity(
        type: PermissionType.location,
        statusPermanentlyDenied: false,
        statusGranted: true,
      );
    }
    
    final response = await Permission.location.status;
    
    return PermissionEntity(
      type: PermissionType.location,
      statusPermanentlyDenied: response.isPermanentlyDenied,
      statusGranted: response.isGranted,
    );
  }
}
