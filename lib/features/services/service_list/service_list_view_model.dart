import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../components/service_type_item/service_type_item_view_model.dart';
import '../models/monthly_service.dart';
import '../use_case/get_recent_services_use_case.dart';
import '../use_case/get_service_by_month_use_case.dart';
import 'service_list_view_controller.dart';

class ServiceListViewModel extends ServiceListProtocol {
  bool _isLoading = true;
  List<MonthlyService>? _monthlyService;
  Servico? _mostRecentService;

  @override
  final Localization l10n;
  final GetRecentServiceUseCaseProtocol getRecentServiceUseCase;
  final GetServiceByMonthUseCaseProtocol getServiceByMonthUseCase;

  ServiceListViewModel({
    required this.getRecentServiceUseCase,
    required this.getServiceByMonthUseCase,
    required this.l10n,
  });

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
      return ServiceTypeItemViewModel(monthlyServiceType: service, l10n: l10n);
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
        onFailureGetMonthlyServices?.call(error.description);
      },
    );
  }

  @override
  void getServices() {
    _setIsLoading(true);
    getServiceByMonthUseCase.execute(success: (services) {
      _setIsLoading(false);
      _monthlyService = services;
    }, failure: (error) {
      _setIsLoading(false);
    });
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
  void didTapServiceItem((String, String) dateOfService) {
    onTapServiceListAll?.call(dateOfService);
  }

  @override
  void didTapServiceType() {
    onTapServiceType?.call();
  }
}
