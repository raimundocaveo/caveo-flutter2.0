import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../service_list/service_list_view_controller.dart';
import '../service_list/service_list_view_model.dart';
import '../use_case/get_recent_services_use_case.dart';

class ServiceFactory {
  static const serviceListRoute = '/service_list';

  static StatefulWidget serviceList() {
    final serviceRoutes = ServicesRoutes();
    final getRecentServiceUseCase = GetRecentServiceUseCase(routes: serviceRoutes);

    final viewModel = ServiceListViewModel(
      getRecentServiceUseCase: getRecentServiceUseCase,
    );

    return ServiceListViewController(viewModel: viewModel);
  }
}
