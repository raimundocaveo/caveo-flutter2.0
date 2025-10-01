import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repository/get_activity_permission_repository.dart';
import '../data/repository/get_activity_permission_repository_impl.dart';
import '../data/repository/get_activity_permission_status_repository.dart';
import '../data/repository/get_activity_permission_status_repository_impl.dart';
import '../data/repository/get_location_permission_repository.dart';
import '../data/repository/get_location_permission_repository_impl.dart';
import '../data/repository/get_location_permission_status_repository.dart';
import '../data/repository/get_location_permission_status_repository_impl.dart';
import '../data/services/get_activity_permission_gateway.dart';
import '../data/services/get_activity_permission_gateway_impl.dart';
import '../data/services/get_activity_permission_status_gateway.dart';
import '../data/services/get_activity_permission_status_gateway_impl.dart';
import '../data/services/get_location_permission_gateway.dart';
import '../data/services/get_location_permission_gateway_impl.dart';
import '../data/services/get_location_permission_status_gateway.dart';
import '../data/services/get_location_permission_status_gateway_impl.dart';
import '../ui/viewmodel/permissions_viewmodel.dart';

class PermissionsProvider {
  List<SingleChildWidget> execute() {
    return [
      Provider<GetLocationPermissionGateway>(
        create: (context) => GetLocationPermissionGatewayImpl(),
      ),
      Provider<GetLocationPermissionStatusGateway>(
        create: (context) => GetLocationPermissionStatusGatewayImpl(),
      ),
      Provider<GetActivityPermissionStatusGateway>(
        create: (context) => GetActivityPermissionStatusGatewayImpl(),
      ),
      Provider<GetActivityPermissionGateway>(
        create: (context) => GetActivityPermissionGatewayImpl(),
      ),
      Provider<GetLocationPermissionRepository>(
        create: (context) => GetLocationPermissionRepositoryImpl(
          gateway: context.read<GetLocationPermissionGateway>(),
        ),
      ),
      Provider<GetLocationPermissionStatusRepository>(
        create: (context) => GetLocationPermissionStatusRepositoryImpl(
          gateway: context.read<GetLocationPermissionStatusGateway>(),
        ),
      ),
      Provider<GetActivityPermissionStatusRepository>(
        create: (context) => GetActivityPermissionStatusRepositoryImpl(
          gateway: context.read<GetActivityPermissionStatusGateway>(),
        ),
      ),
      Provider<GetActivityPermissionRepository>(
        create: (context) => GetActivityPermissionRepositoryImpl(
          gateway: context.read<GetActivityPermissionGateway>(),
        ),
      ),
      ChangeNotifierProvider(
        create: (context) => PermissionsViewModel(
          locationRepository: context.read<GetLocationPermissionRepository>(),
          activityRepository: context.read<GetActivityPermissionRepository>(),
          locationsStatusRepository:
              context.read<GetLocationPermissionStatusRepository>(),
          activityStatusRepository:
              context.read<GetActivityPermissionStatusRepository>(),
        ),
      ),
    ];
  }
}
