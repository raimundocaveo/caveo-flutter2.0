import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/utils/constants.dart';
import '../service_desciption/service_description_view_controller.dart';
import '../service_desciption/service_description_view_model.dart';
import '../service_type/service_type_view_controller.dart';
import '../service_type/service_type_view_model.dart';
import '../use_cases/get_type_service_use_case.dart';

class ServiceFactory {
  ServiceFactory._();
  static const String serviceDescriptionRoute = '/service_description';
  static const String serviceTypeRoute = '/service_type';

  static StatefulWidget serviceType() {
    final service = Servico();
    final serviceRoutes = ServicesRoutes();
    final getTypeServiceUseCase = GetTypeServiceUseCase(routes: serviceRoutes);
    final viewModel = ServiceTypeViewModel(
      service: service,
      getTypeServiceUseCase: getTypeServiceUseCase,
    );

    return ServiceTypeViewController(key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget serviceDescription() {
    final viewModel = ServiceDescriptionViewModel();

    return ServiceDescriptionViewController(viewModel: viewModel);
  }
}
