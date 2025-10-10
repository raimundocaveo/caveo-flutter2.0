import 'package:permission_handler/permission_handler.dart';

import '../../domain/services/get_activity_permission_service.dart';

class GetActivityPermissionServiceImpl implements GetActivityPermissionService {
  @override
  Future<bool> getActivityPermission() async {
    final response = await Permission.appTrackingTransparency.request();
    return response.isGranted;
  }
}
