import '../../../shared/models/fatura_model.dart';
import '../../../shared/utils/date_format_utils.dart';
import 'service_list_view_controller.dart';

class ServiceListViewModel extends ServiceListProtocol {
  bool _isLoading = true;
  Fatura? _mostRecentService;

  @override
  bool get isLoading => _isLoading;

  @override
  String get recentServiceSubtitle => _mostRecentService?.client?.commercialName ?? '';

  @override
  String get recentServiceTitle => DateFormatUtils.yMMMMd(_mostRecentService?.updatedAt ?? '') ?? '';

  void _setIsLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void didTapRecentService() {
    // TODO: implement didTapRecentService
  }
}
