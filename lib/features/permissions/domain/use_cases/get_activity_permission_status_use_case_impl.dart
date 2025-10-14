import 'dart:io';

import '../entity/permission_status_entity.dart';
import '../services/get_activity_permission_status_service.dart';
import 'get_activity_permission_status_use_case.dart';

class GetActivityPermissionStatusUseCaseImpl
    implements GetActivityPermissionStatusUseCase {
  final GetActivityPermissionStatusService service;

  GetActivityPermissionStatusUseCaseImpl({
    required this.service,
  });

  @override
  Future<PermissionEntity> getActivityPermissionStatus() async {
    if (Platform.isAndroid) {
      return PermissionEntity(
        type: PermissionType.activity,
        statusPermanentlyDenied: false,
        statusGranted: true,
      );
    }
    return await service.getActivityPermissionStatus();
  }
}
