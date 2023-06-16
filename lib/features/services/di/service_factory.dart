import 'package:flutter/material.dart';

import '../service_list/service_list_view_controller.dart';
import '../service_list/service_list_view_model.dart';

class ServiceFactory {
  static const serviceRoute = '/service';

  static StatefulWidget serviceList() {
    final viewModel = ServiceListViewModel();

    return ServiceListViewController(viewModel: viewModel);
  }
}
