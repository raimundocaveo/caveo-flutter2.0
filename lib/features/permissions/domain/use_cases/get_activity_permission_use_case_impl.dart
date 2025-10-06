import 'package:result_dart/result_dart.dart';

import '../services/get_activity_permission_service.dart';
import 'get_activity_permission_use_case.dart';

class GetActivityPermissionUseCaseImpl implements GetActivityPermissionUseCase {
  final GetActivityPermissionService gateway;

  GetActivityPermissionUseCaseImpl({
    required this.gateway,
  });

  @override
  AsyncResult<bool> getActivityPermission() async {
    return await gateway.getActivityPermission();
  }
}
