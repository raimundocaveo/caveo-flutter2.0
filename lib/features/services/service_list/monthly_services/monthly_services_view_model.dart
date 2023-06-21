import '../../../../models/date_range.dart';
import '../../../../shared/models/servico_model.dart';
import '../../use_cases/get_services_by_date_range_use_case.dart';
import 'components/monthly_service_list_view_model.dart';
import 'components/monthly_services_list.dart';
import 'monthly_services_view.dart';

class MonthlyServicesViewModel extends MonthlyServicesViewModelProtocol {
  bool _isLoading = true;
  final DateRange dateRange;
  final GetServicesByDateRangeUseCaseProtocol getServices;
  List<Servico> _services = List.empty(growable: true);

  MonthlyServicesViewModel({
    required this.dateRange,
    required this.getServices,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  List<(String, MonthlyServiceListViewModelProtocol)> get tabs {
    final allServicesTab = (
      'Todos',
      MonthlyServiceListViewModel(services: _services),
    );
    final billedServicesTab = (
      'Faturado',
      MonthlyServiceListViewModel(services: _billedServices()),
    );
    final unbilledServicesTab = (
      'Não Faturado',
      MonthlyServiceListViewModel(services: _unbilledServices()),
    );

    return [
      allServicesTab,
      billedServicesTab,
      unbilledServicesTab,
    ];
  }

  @override
  void loadContent() {
    _setLoading(true);
    getServices.execute(
      success: (services) {
        _services = services;
      },
      failure: (error) {
        // TODO: Failure
      },
      onComplete: () => _setLoading(false),
    );
  }

  List<Servico> _billedServices() {
    return _services.where((service) {
      return service.status == ServicoStatus.FATURADO.toString();
    }).toList();
  }

  List<Servico> _unbilledServices() {
    return _services.where((service) {
      return service.status != ServicoStatus.FATURADO.toString();
    }).toList();
  }

  void _setLoading(bool status) {
    _isLoading = status;
    notifyListeners();
  }
}
