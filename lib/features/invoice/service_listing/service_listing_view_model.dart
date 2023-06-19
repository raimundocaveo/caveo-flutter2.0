import '../../../shared/models/fatura_model.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../components/service_item/service_item_view.dart';
import '../components/service_item/service_item_view_model.dart';
import '../use_cases/get_services_use_case.dart';
import 'service_listing_view_controller.dart';

class ServiceListingViewModel extends ServiceListingProtocol implements ServiceItemViewModelDelegate {
  bool _isLoading = true;
  final _services = List<Servico>.empty(growable: true);
  final _selectedServices = List<Servico>.empty(growable: true);

  final Fatura invoice;
  final GetServicesUseCaseProtocol getServicesUseCase;

  ServiceListingViewModel({required this.invoice, required this.getServicesUseCase});

  @override
  bool get isLoading => _isLoading;

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  List<ServiceItemViewModelProtocol> get serviceItemViewModels {
    return _services.map((service) {
      return ServiceItemViewModel(
        service: service,
        serviceItemViewModelDelegate: this,
        isSelected: _selectedServices.contains(service),
      );
    }).toList();
  }

  @override
  void getServices() {
    _setIsLoading(true);
    getServicesUseCase.execute(
      date: DateTime.now().toFormattedString(DateFormatType.request),
      clientId: invoice.client?.id.toString() ?? '',
      success: (services) {
        _services.addAll(services);
        _setIsLoading(false);
      },
      failure: (error) {
        onFailureGetServices?.call(error.description);
      },
    );
  }

  @override
  void didTapNextStep() {
    invoice.servicos = _selectedServices;

    onTapNextStep?.call(invoice);
  }

  @override
  void onChangedCheckbox(Servico service) {
    if (_selectedServices.contains(service)) {
      _selectedServices.remove(service);
    } else {
      _selectedServices.add(service);
    }
    notifyListeners();
  }

  void _setIsLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
