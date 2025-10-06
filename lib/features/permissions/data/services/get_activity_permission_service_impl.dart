import 'package:permission_handler/permission_handler.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/services/get_activity_permission_service.dart';

class GetActivityPermissionServiceImpl implements GetActivityPermissionService {
  @override
  AsyncResult<bool> getActivityPermission() async {
    final response = await Permission.appTrackingTransparency.request();
    if (response.isGranted) {
      return const Success(true);
    } else {
      return Failure(Exception('Location permission not granted'));
    }
  }
}
