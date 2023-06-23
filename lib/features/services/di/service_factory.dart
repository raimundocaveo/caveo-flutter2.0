import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../service_desciption/service_description_view_controller.dart';
import '../service_desciption/service_description_view_model.dart';
import '../service_list/service_list_view_controller.dart';
import '../service_list/service_list_view_model.dart';
import '../service_type/service_type_view_controller.dart';
import '../service_type/service_type_view_model.dart';
import '../use_cases/get_recent_services_use_case.dart';
import '../use_cases/get_service_by_month_use_case.dart';
import '../use_cases/get_type_service_use_case.dart';

class ServiceFactory {
  static const serviceListRoute = '/service_list';
  static const serviceTypeRoute = '/service_type';
  static const serviceDescriptionRoute = '/service_description';

  static StatefulWidget serviceList() {
    final serviceRoutes = ServicesRoutes();
    final l10n = Localize.instance.l10n;
    final getRecentServiceUseCase = GetRecentServiceUseCase(routes: serviceRoutes);

    final getServicesUseCase = GetServiceByMonthUseCase(routes: serviceRoutes);

    final viewModel = ServiceListViewModel(
      l10n: l10n,
      getRecentServiceUseCase: getRecentServiceUseCase,
      getServiceByMonthUseCase: getServicesUseCase,
    );

    return ServiceListViewController(viewModel: viewModel);
  }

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
