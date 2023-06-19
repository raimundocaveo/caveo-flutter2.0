import '../../../shared/models/servico_model.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../invoice/models/monthly_invoice.dart';
import '../components/service_type_item/service_type_item_view_model.dart';
import '../use_case/get_recent_services_use_case.dart';
import 'service_list_view_controller.dart';

class ServiceListViewModel extends ServiceListProtocol {
  bool _isLoading = true;
  List<MonthlyInvoice>? _monthlyService;
  Servico? _mostRecentService;

  final GetRecentServiceUseCaseProtocol getRecentServiceUseCase;

  ServiceListViewModel({required this.getRecentServiceUseCase});

  @override
  bool get isLoading => _isLoading;

  @override
  String get recentServiceSubtitle => _mostRecentService?.cliente?.commercialName ?? '';

  @override
  String get recentServiceTitle => DateFormatUtils.yMMMMd(_mostRecentService?.updatedAt ?? '') ?? '';

  // @override
  // List<Servico> get serviceList => _mostRecentService?;

  @override
  List<ServiceTypeItemViewModel> get serviceViewModels {
    final viewModels = _monthlyService?.map((service) {
      return ServiceTypeItemViewModel(monthlyServiceType: service);
    }).toList();

    return viewModels ?? [];
  }

  @override
  void getRecentServices() {
    _setIsLoading(true);
    getRecentServiceUseCase.execute(
      success: (services) {
        _mostRecentService = services.first;
        _setIsLoading(false);
      },
      failure: (error) {
        _setIsLoading(false);
      },
    );
  }

  void _setIsLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void didTapRecentService() {
    final service = _mostRecentService;
    if (service == null) return;
    onTapResumeService?.call(service);
  }

  @override
  void didTapServiceItem(Map<String, dynamic> args) {
    onTapServiceItem?.call(args);
  }
}
