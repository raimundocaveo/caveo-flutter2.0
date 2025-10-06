import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../domain/repository/get_activity_permission_repository.dart';
import '../data/repository/get_activity_permission_repository_impl.dart';
import '../domain/repository/get_location_permission_repository.dart';
import '../data/repository/get_location_permission_repository_impl.dart';
import '../domain/services/get_activity_permission_gateway.dart';
import '../data/services/get_activity_permission_gateway_impl.dart';
import '../domain/services/get_location_permission_gateway.dart';
import '../data/services/get_location_permission_gateway_impl.dart';
import '../ui/viewmodel/permissions_viewmodel.dart';

class PermissionsProvider {
  List<SingleChildWidget> execute() {
    return [
      Provider<GetLocationPermissionGateway>(
        create: (context) => GetLocationPermissionGatewayImpl(),
      ),
      Provider<GetActivityPermissionGateway>(
        create: (context) => GetActivityPermissionGatewayImpl(),
      ),
      Provider<GetLocationPermissionRepository>(
        create: (context) => GetLocationPermissionRepositoryImpl(
          gateway: context.read<GetLocationPermissionGateway>(),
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
        ),
      ),
    ];
  }
}
