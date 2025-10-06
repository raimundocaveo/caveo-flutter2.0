import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../domain/use_cases/get_activity_permission_use_case.dart';
import '../domain/use_cases/get_activity_permission_use_case_impl.dart';
import '../domain/use_cases/get_location_permission_use_case.dart';
import '../domain/use_cases/get_location_permission_use_case_impl.dart';
import '../domain/services/get_activity_permission_service.dart';
import '../data/services/get_activity_permission_service_impl.dart';
import '../domain/services/get_location_permission_service.dart';
import '../data/services/get_location_permission_service_impl.dart';
import '../ui/viewmodel/permissions_viewmodel.dart';

class PermissionsProvider {
  List<SingleChildWidget> execute() {
    return [
      Provider<GetLocationPermissionService>(
        create: (context) => GetLocationPermissionServiceImpl(),
      ),
      Provider<GetActivityPermissionService>(
        create: (context) => GetActivityPermissionServiceImpl(),
      ),
      Provider<GetLocationPermissionUseCase>(
        create: (context) => GetLocationPermissionUseCaseImpl(
          gateway: context.read<GetLocationPermissionService>(),
        ),
      ),
      Provider<GetActivityPermissionUseCase>(
        create: (context) => GetActivityPermissionUseCaseImpl(
          gateway: context.read<GetActivityPermissionService>(),
        ),
      ),
      ChangeNotifierProvider(
        create: (context) => PermissionsViewModel(
          locationRepository: context.read<GetLocationPermissionUseCase>(),
          activityRepository: context.read<GetActivityPermissionUseCase>(),
        ),
      ),
    ];
  }
}
