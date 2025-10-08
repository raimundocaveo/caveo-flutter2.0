import 'package:permission_handler/permission_handler.dart';

import '../../domain/services/get_activity_permission_status_service.dart';

class GetActivityPermissionStatusServiceImpl implements GetActivityPermissionStatusService {
  @override
  Future<bool> getActivityPermissionStatus() async {
    final response = await Permission.appTrackingTransparency.request();
    if (response.isGranted) {
      return true;
    } else {
      return false;
    }
  }
}
