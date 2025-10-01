import 'package:result_dart/result_dart.dart';

import '../services/get_activity_permission_status_gateway.dart';
import 'get_activity_permission_status_repository.dart';

class GetActivityPermissionStatusRepositoryImpl
    implements GetActivityPermissionStatusRepository {
  final GetActivityPermissionStatusGateway gateway;

  GetActivityPermissionStatusRepositoryImpl({
    required this.gateway,
  });

  @override
  AsyncResult<bool> getActivityPermissionStatus() async {
    return await gateway.getActivityPermissionStatus();
  }
}
