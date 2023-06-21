import '../../../../models/date_range.dart';
import 'monthly_services_view.dart';

class MonthlyServicesViewModel extends MonthlyServicesViewModelProtocol {
  final DateRange dateRange;

  MonthlyServicesViewModel({required this.dateRange});

  @override
  bool get isLoading => false;

  @override
  List<(String, String)> get tabs {
    return [
      ('tab1', 'content1'),
      ('tab2', 'content2'),
      ('tab3', 'content3'),
    ];
  }
}
