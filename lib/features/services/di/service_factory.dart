import 'package:flutter/material.dart';

import '../../../models/date_range.dart';
import '../service_list/monthly_services/monthly_services_view_controller.dart';
import '../service_list/monthly_services/monthly_services_view_model.dart';
import '../service_type/service_type_view_controller.dart';
import '../service_type/service_type_view_model.dart';

class ServiceFactory {
  static const monthlyServicesRoute = '/monthly_services';

  static StatefulWidget serviceType() {
    final viewModel = ServiceTypeViewModel();

    return ServiceTypeViewController(
      viewModel: viewModel,
    );
  }

  static StatefulWidget monthlyServices(DateRange dateRange) {
    final viewModel = MonthlyServicesViewModel(dateRange: dateRange);
    return MonthlyServices(viewModel: viewModel);
  }
}
