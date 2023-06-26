import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/date_range.dart';
import '../../../support/utils/localize.dart';
import '../service_list/monthly_services/monthly_services_view_controller.dart';
import '../service_list/monthly_services/monthly_services_view_model.dart';
import '../service_list/service_list_view_controller.dart';
import '../service_list/service_list_view_model.dart';
import '../service_type/service_type_view_controller.dart';
import '../service_type/service_type_view_model.dart';
import '../use_cases/get_recent_services_use_case.dart';
import '../use_cases/get_service_by_month_use_case.dart';
import '../use_cases/get_services_by_date_range_use_case.dart';

class ServiceFactory {
  static const serviceTypeRoute = '/service_type';
  static const monthlyServicesRoute = '/monthly_services';
  static const serviceListRoute = '/service_list';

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

  static StatefulWidget monthlyServices(DateRange dateRange) {
    final l10n = Localize.instance.l10n;
    final routes = ServicesRoutes();
    final getServices = GetServicesByDateRangeUseCase(routes: routes);

    final viewModel = MonthlyServicesViewModel(
      l10n: l10n,
      dateRange: dateRange,
      getServices: getServices,
    );
    return MonthlyServicesViewController(viewModel: viewModel);
  }
}
