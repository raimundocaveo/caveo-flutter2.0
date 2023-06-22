import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/utils/localize.dart';
import '../service_list/service_list_view_controller.dart';
import '../service_list/service_list_view_model.dart';
import '../service_medical_duty_type/service_medical_duty_type_view_controller.dart';
import '../service_medical_duty_type/service_medical_duty_type_view_model.dart';
import '../service_type/service_type_view_controller.dart';
import '../service_type/service_type_view_model.dart';
import '../use_case/get_recent_services_use_case.dart';
import '../use_case/get_service_by_month_use_case.dart';

class ServiceFactory {
  static const serviceListRoute = '/service_list';
  static const serviceTypeRoute = '/service_type';
  static const serviceMedicalDutyRoute = '/service_medical_duty';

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
    final viewModel = ServiceTypeViewModel();

    return ServiceTypeViewController(
      viewModel: viewModel,
    );
  }

  static StatefulWidget serviceMedicalDutyType({required Servico service}) {
    final l10n = Localize.instance.l10n;

    final viewModel = ServiceDutyTypeViewModel(l10n: l10n, service: service);

    return ServiceDutyTypeViewController(viewModel: viewModel);
  }
}
