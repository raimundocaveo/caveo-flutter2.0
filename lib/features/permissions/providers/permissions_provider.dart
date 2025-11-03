import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/services/get_activity_permission_service_impl.dart';
import '../data/services/get_activity_permission_status_service_impl.dart';
import '../domain/services/get_activity_permission_service.dart';
import '../domain/services/get_activity_permission_status_service.dart';
import '../domain/use_cases/get_activity_permission_status_use_case.dart';
import '../domain/use_cases/get_activity_permission_status_use_case_impl.dart';
import '../domain/use_cases/get_activity_permission_use_case.dart';
import '../domain/use_cases/get_activity_permission_use_case_impl.dart';
import '../ui/viewmodel/permissions_viewmodel.dart';

class PermissionsProvider {
  List<SingleChildWidget> execute() {
    return [
      Provider<GetActivityPermissionService>(
        create: (context) => GetActivityPermissionServiceImpl(),
      ),
      Provider<GetActivityPermissionStatusService>(
        create: (context) => GetActivityPermissionStatusServiceImpl(),
      ),
      Provider<GetActivityPermissionUseCase>(
        create: (context) => GetActivityPermissionUseCaseImpl(
          service: context.read<GetActivityPermissionService>(),
        ),
      ),
      Provider<GetActivityPermissionStatusUseCase>(
        create: (context) => GetActivityPermissionStatusUseCaseImpl(
          service: context.read<GetActivityPermissionStatusService>(),
        ),
      ),
      ChangeNotifierProvider(
        create: (context) => PermissionsViewModel(
          activityUseCase: context.read<GetActivityPermissionUseCase>(),
          activityStatusUseCase: context.read<GetActivityPermissionStatusUseCase>(),
        ),
      ),
    ];
  }
}
