import '../services/get_activity_permission_status_service.dart';
import 'get_activity_permission_status_use_case.dart';

class GetActivityPermissionStatusUseCaseImpl implements GetActivityPermissionStatusUseCase {
  final GetActivityPermissionStatusService service;

  GetActivityPermissionStatusUseCaseImpl({
    required this.service,
  });

  @override
  Future<bool> getActivityPermissionStatus() async {
    return await service.getActivityPermissionStatus();
  }
}
