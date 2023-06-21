import '../../../../models/date_range.dart';
import '../../../../shared/models/servico_model.dart';
import '../../use_cases/get_services_by_date_range_use_case.dart';
import 'monthly_services_view.dart';

class MonthlyServicesViewModel extends MonthlyServicesViewModelProtocol {
  final DateRange dateRange;
  final GetServicesByDateRangeUseCaseProtocol getServices;
  List<Servico> _services = List.empty(growable: true);

  MonthlyServicesViewModel({
    required this.dateRange,
    required this.getServices,
  });

  @override
  bool get isLoading => false;

  @override
  List<(String, List<Servico>)> get tabs {
    return [
      ('tab1', _services),
      ('tab2', _billedServices()),
      ('tab3', _unbilledServices()),
    ];
  }

  @override
  void loadContent() {
    getServices.execute(
      success: (services) {
        _services = services;
      },
      failure: (error) {
        // TODO: Failure
      },
      onComplete: () => notifyListeners(),
    );
  }

  List<Servico> _billedServices() {
    return _services.where((service) {
      return service.status == ServicoStatus.FATURADO.toString();
    }).toList();
  }

  List<Servico> _unbilledServices() {
    return _services.where((service) {
      return service.status == ServicoStatus.NAO_FATURADO.toString();
    }).toList();
  }
}
