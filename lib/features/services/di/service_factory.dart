import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../service_list/service_list_view_controller.dart';
import '../service_list/service_list_view_model.dart';

class ServiceFactory {
  static const serviceRoute = '/service_list';

  static StatefulWidget serviceList() {
    final routes = ServicesRoutes();
    final viewModel = ServiceListViewModel();

    return ServiceListViewController(viewModel: viewModel);
  }
}
