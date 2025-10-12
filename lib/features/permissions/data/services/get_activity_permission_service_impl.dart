import 'package:permission_handler/permission_handler.dart';

import '../../../../support/utils/simulator_detector.dart';
import '../../domain/services/get_activity_permission_service.dart';

class GetActivityPermissionServiceImpl implements GetActivityPermissionService {
  @override
  Future<bool> getActivityPermission() async {
    final isSimulator = await SimulatorDetector.isSimulator;

    if (isSimulator) return true;
    
    final response = await Permission.appTrackingTransparency.request();
    
    return response.isGranted;
  }
}
