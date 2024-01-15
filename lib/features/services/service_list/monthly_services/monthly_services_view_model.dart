import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../models/date_range.dart';
import '../../../../shared/models/servico_model.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../use_cases/get_services_by_date_range_use_case.dart';
import 'components/monthly_service_list/monthly_service_list.dart';
import 'components/monthly_service_list/monthly_service_list_view_model.dart';
import 'monthly_services_view_controller.dart';

class MonthlyServicesViewModel extends MonthlyServicesProtocol {
  bool _isLoading = true;
  List<Servico> _services = List.empty(growable: true);

  final Localization l10n;
  final DateRange dateRange;
  final GetServicesByDateRangeUseCaseProtocol getServices;

  MonthlyServicesViewModel({
    required this.l10n,
    required this.dateRange,
    required this.getServices,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  List<(String, MonthlyServiceListViewModelProtocol)> get tabs {
    final allServicesTab = (
      l10n.allServiceTabLabel,
      MonthlyServiceListViewModel(services: _services),
    );
    final issuedInvoiceTab = (
      l10n.issuedInvoiceLabel,
      MonthlyServiceListViewModel(services: _billedServices()),
    );
    final unbilledServicesTab = (
      l10n.unbilledServiceTabLabel,
      MonthlyServiceListViewModel(services: _unbilledServices()),
    );

    return [
      allServicesTab,
      issuedInvoiceTab,
      unbilledServicesTab,
    ];
  }

  @override
  void loadContent() {
    _setLoading(true);
    getServices.execute(
      dateRange: dateRange,
      success: (services) {
        _services = services;
      },
      failure: (error) {
        onFailure?.call(l10n, error.description);
      },
      onComplete: () => _setLoading(false),
    );
  }

  List<Servico> _billedServices() {
    return _services.where((service) {
      return service.status == Constants.invoiceStatusBilled;
    }).toList();
  }

  List<Servico> _unbilledServices() {
    return _services.where((service) {
      return service.status != Constants.invoiceStatusBilled;
    }).toList();
  }

  void _setLoading(bool status) {
    _isLoading = status;
    notifyListeners();
  }

  @override
  void didTapService(Servico service) {
    EventTrigger.triggerEvent(
      event: Event.visualizou_servicos,
      parameters: {'tipo_aba': service.status ?? ''},
    );
    onTapServiceItem?.call(service);
  }
}
