
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../../../models/date_range.dart';
import '../../../shared/models/servico_model.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/utils/event_trigger.dart';
import '../components/service_type_item/service_type_item_view_model.dart';
import '../models/monthly_service.dart';
import '../use_cases/get_recent_services_use_case.dart';
import '../use_cases/get_service_by_month_use_case.dart';
import 'service_list_view_controller.dart';

class ServiceListViewModel extends ServiceListProtocol {
  bool _isLoading = true;
  List<MonthlyService> _monthlyService = [];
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
  String get recentServiceTitle => DateFormatUtils.yMMMMd(_mostRecentService?.data ?? '') ?? '';

  @override
  List<ServiceTypeItemViewModel> get serviceViewModels {
    final viewModels = _monthlyService.map((service) {
      return ServiceTypeItemViewModel(monthlyService: service, l10n: l10n);
    }).toList();

    return viewModels;
  }

  @override
  void loadContent() {
    _getRecentServices();
    _getServices();
    EventTrigger.triggerEvent(event: Event.visualizouServicosListagem);
  }

  @override
  void didTapRecentService() {
    final service = _mostRecentService;
    if (service == null) return;
    onTapResumeService?.call(service);
  }

  @override
  void didTapServiceItem(DateRange dateRange) {
    onTapService?.call(dateRange);
  }

  @override
  void didTapServiceType() {
    onTapServiceType?.call();
  }

  void _getRecentServices() {
    _setIsLoading(true);
    getRecentServiceUseCase.execute(
      success: (services) {
        _mostRecentService = services.isEmpty ? null : services.first;
        _setIsLoading(false);
      },
      failure: (error) async{
          await Sentry.captureMessage('Erro ao buscar serviço recente: ${error.description}');  
        _setIsLoading(false);
        onFailureGetMonthlyServices?.call(error.description);
      },
    );
  }

  void _getServices() {
    _setIsLoading(true);
    getServiceByMonthUseCase.execute(success: (services) {
      _monthlyService = services;
      _setIsLoading(false);
    }, failure: (error) async {
        await Sentry.captureMessage('Erro ao buscar serviços por mês: ${error.description}');  
        onFailureGetMonthlyServices?.call(error.description);
      _setIsLoading(false);
    });
  }

  void _setIsLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
