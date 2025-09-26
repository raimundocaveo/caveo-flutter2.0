import 'package:permission_handler/permission_handler.dart';
import 'package:result_dart/result_dart.dart';

import 'get_activity_permission_status_gateway.dart';

class GetActivityPermissionStatusGatewayImpl
    implements GetActivityPermissionStatusGateway {
  @override
  AsyncResult<bool> getActivityPermissionStatus() async {
    final response = await Permission.appTrackingTransparency.status;
    if (response.isGranted) {
      return const Success(true);
    } else {
      return Failure(Exception('Location permission not granted'));
    }
  }
}
