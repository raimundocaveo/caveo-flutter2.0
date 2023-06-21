import '../../../../models/date_range.dart';
import 'monthly_services_view.dart';

class MonthlyServicesViewModel extends MonthlyServicesViewModelProtocol {
  final DateRange dateRange;

  MonthlyServicesViewModel({required this.dateRange});

  @override
  String get startDate => dateRange.firstDay;

  @override
  String get endDate => dateRange.lastDay;
}
