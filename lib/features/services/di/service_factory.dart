import 'package:flutter/material.dart';

import '../service_type/service_type_view_controller.dart';
import '../service_type/service_type_view_model.dart';

class ServiceFactory {
  ServiceFactory._();

  static StatefulWidget serviceType() {
    final viewModel = ServiceTypeViewModel();

    return ServiceTypeViewController(
      viewModel: viewModel,
    );
  }
}
