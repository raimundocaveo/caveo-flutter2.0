import 'package:permission_handler/permission_handler.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_result_client.dart';
import 'get_location_permission_gateway.dart';

class GetLocationPermissionGatewayImpl implements GetLocationPermissionGateway {
  final AsyncResultClient asyncResultClient;

  GetLocationPermissionGatewayImpl({
    required this.asyncResultClient,
  });

  @override
  AsyncResult<Unit> getLocationPermission() async {
    final response = await Permission.location.status;
    if (response == PermissionStatus.granted) {
      return const Success(unit);
    } else {
      return Failure(Exception('Location permission not granted'));
    }
  }
}
