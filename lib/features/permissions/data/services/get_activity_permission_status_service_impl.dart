import 'package:permission_handler/permission_handler.dart';

import '../../../../support/utils/simulator_detector.dart';
import '../../domain/entity/permission_status_entity.dart';
import '../../domain/services/get_activity_permission_status_service.dart';

class GetActivityPermissionStatusServiceImpl
    implements GetActivityPermissionStatusService {
  @override
  Future<PermissionEntity> getActivityPermissionStatus() async {
    final isSimulator = await SimulatorDetector.isSimulator;

    if (isSimulator) {
      return PermissionEntity(
        type: PermissionType.activity,
        statusPermanentlyDenied: false,
        statusGranted: true,
      );
    }
    
    final response = await Permission.appTrackingTransparency.status;
    
    return PermissionEntity(
      type: PermissionType.activity,
      statusPermanentlyDenied: response.isPermanentlyDenied,
      statusGranted: response.isGranted,
    );
  }
}
