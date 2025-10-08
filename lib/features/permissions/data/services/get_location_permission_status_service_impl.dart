import 'package:permission_handler/permission_handler.dart';

import '../../domain/services/get_location_permission_status_service.dart';

class GetLocationPermissionStatusServiceImpl implements GetLocationPermissionStatusService {
  @override
  Future<bool> getLocationPermissionStatus() async {
    final response = await Permission.location.request();
    if (response.isGranted) {
      return true;
    } else {
      return false;
    }
  }
}
