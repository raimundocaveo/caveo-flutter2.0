import 'package:result_dart/result_dart.dart';

import '../../domain/repository/get_activity_permission_repository.dart';
import '../../domain/services/get_activity_permission_gateway.dart';

class GetActivityPermissionRepositoryImpl
    implements GetActivityPermissionRepository {
  final GetActivityPermissionGateway gateway;

  GetActivityPermissionRepositoryImpl({
    required this.gateway,
  });

  @override
  AsyncResult<bool> getActivityPermission() async {
    return await gateway.getActivityPermission();
  }
}
