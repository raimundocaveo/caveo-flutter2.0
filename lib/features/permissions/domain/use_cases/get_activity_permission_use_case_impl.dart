import 'dart:io';

import '../services/get_activity_permission_service.dart';
import 'get_activity_permission_use_case.dart';

class GetActivityPermissionUseCaseImpl implements GetActivityPermissionUseCase {
  final GetActivityPermissionService service;

  GetActivityPermissionUseCaseImpl({
    required this.service,
  });

  @override
  Future<bool> getActivityPermission() async {
    if (Platform.isAndroid) {
      return true;
    }
    return await service.getActivityPermission();
  }
}
