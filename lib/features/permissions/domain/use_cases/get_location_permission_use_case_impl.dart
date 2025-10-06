import 'package:result_dart/result_dart.dart';

import '../services/get_location_permission_service.dart';
import 'get_location_permission_use_case.dart';

class GetLocationPermissionUseCaseImpl implements GetLocationPermissionUseCase {
  final GetLocationPermissionService gateway;

  GetLocationPermissionUseCaseImpl({
    required this.gateway,
  });

  @override
  AsyncResult<bool> getLocationPermission() async {
    return await gateway.getLocationPermission();
  }
}
