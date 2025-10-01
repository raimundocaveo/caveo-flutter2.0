import 'package:permission_handler/permission_handler.dart';
import 'package:result_dart/result_dart.dart';

import 'get_location_permission_status_gateway.dart';

class GetLocationPermissionStatusGatewayImpl
    implements GetLocationPermissionStatusGateway {
  @override
  AsyncResult<bool> getLocationPermissionStatus() async {
    final response = await Permission.location.status;
    if (response.isGranted) {
      return const Success(true);
    } else {
      return Failure(Exception('Location permission not granted'));
    }
  }
}
