import 'package:permission_handler/permission_handler.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/services/get_location_permission_gateway.dart';

class GetLocationPermissionGatewayImpl implements GetLocationPermissionGateway {

  @override
  AsyncResult<bool> getLocationPermission() async {
    final response = await Permission.location.request();
    if (response.isGranted) {
      return const Success(true);
    } else {
      return Failure(Exception('Location permission not granted'));
    }
  }
}
