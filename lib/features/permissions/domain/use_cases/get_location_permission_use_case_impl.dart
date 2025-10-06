import 'package:result_dart/result_dart.dart';

import '../services/get_location_permission_service.dart';
import 'get_location_permission_use_case.dart';

class GetLocationPermissionUseCaseImpl implements GetLocationPermissionUseCase {
  final GetLocationPermissionService service;

  GetLocationPermissionUseCaseImpl({
    required this.service,
  });

  @override
  AsyncResult<bool> getLocationPermission() async {
    return await service.getLocationPermission();
  }
}
