import 'package:permission_handler/permission_handler.dart';

import '../../domain/services/get_location_permission_service.dart';

class GetLocationPermissionServiceImpl implements GetLocationPermissionService {
  @override
  Future<bool> getLocationPermission() async {
    final response = await Permission.location.request();
    return response.isGranted;
  }
}
