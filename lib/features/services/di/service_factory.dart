import 'package:flutter/material.dart';

import '../service_desciption/service_description_view_controller.dart';
import '../service_desciption/service_description_view_model.dart';
import '../service_type/service_type_view_controller.dart';
import '../service_type/service_type_view_model.dart';

class ServiceFactory {
  ServiceFactory._();
  static const String serviceDescriptionRoute = '/service_description';

  static StatefulWidget serviceType() {
    final viewModel = ServiceTypeViewModel();

    return ServiceTypeViewController(
      viewModel: viewModel,
    );
  }

  static StatefulWidget serviceDescription() {
    final viewModel = ServiceDescriptionViewModel();

    return ServiceDescriptionViewController(viewModel: viewModel);
  }
}
