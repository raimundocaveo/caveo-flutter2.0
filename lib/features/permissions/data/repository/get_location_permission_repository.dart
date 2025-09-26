import 'package:result_dart/result_dart.dart';

import '../service/get_location_permission_gateway.dart';
import 'get_location_permission_repository_impl.dart';

class GetLocationPermissionRepositoryImpl
    implements GetLocationPermissionRepository {
  final GetLocationPermissionGateway getLocationPermissionGateway;

  GetLocationPermissionRepositoryImpl({
    required this.getLocationPermissionGateway,
  });

  @override
  AsyncResult<Unit> getLocationPermission() async {
    return await getLocationPermissionGateway.getLocationPermission();
  }
}
