import 'package:result_dart/result_dart.dart';

import '../../domain/repository/get_location_permission_repository.dart';
import '../../domain/services/get_location_permission_gateway.dart';

class GetLocationPermissionRepositoryImpl
    implements GetLocationPermissionRepository {
  final GetLocationPermissionGateway gateway;

  GetLocationPermissionRepositoryImpl({
    required this.gateway,
  });

  @override
  AsyncResult<bool> getLocationPermission() async {
    return await gateway.getLocationPermission();
  }
}
