import 'package:result_dart/result_dart.dart';

import '../services/get_location_permission_status_gateway.dart';
import 'get_location_permission_status_repository.dart';

class GetLocationPermissionStatusRepositoryImpl
    implements GetLocationPermissionStatusRepository {
  final GetLocationPermissionStatusGateway gateway;

  GetLocationPermissionStatusRepositoryImpl({
    required this.gateway,
  });

  @override
  AsyncResult<bool> getLocationPermissionStatus() async {
    return await gateway.getLocationPermissionStatus();
  }
}
