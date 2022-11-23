import '../../../support/extensions/double_formatter.dart';
import '../models/description_report.dart';
import '../models/monthly_report.dart';
import '../uses_case/monthly_report_use_case.dart';
import 'monthly_report_view_controller.dart';

class MonthlyReportViewModel extends MonthlyReportProtocol {
  final MonthlyReportUseCaseProtocol monthlyReportUseCase;
  MonthlyReport? _monthlyReport;
  bool _isLoading = true;

  MonthlyReportViewModel({required this.monthlyReportUseCase});

  @override
  String get year => _monthlyReport?.year ?? '';

  @override
  String get month => _monthlyReport?.month ?? '';

  @override
  String get dividends => _monthlyReport?.dividends.toString() ?? 0.toString();

  @override
  String get proLabore => _monthlyReport?.proLabore.toString() ?? 0.toString();

  @override
  String get totalExpenses => _monthlyReport?.totalExpenses.toString() ?? 0.toString();

  @override
  String get totalInvoice => _monthlyReport?.totalLiquid.toString() ?? 0.toString();

  @override
  void getMonthlyReport() {
    monthlyReportUseCase.execute(
      month: '11',
      year: '2022',
      success: (report) {
        _monthlyReport = report;
        _changeLoadingStatus(false);
      },
      failure: (error) {},
    );
  }

  @override
  List<DescriptionReport> get revenueList => _monthlyReport?.revenue.clients ?? [];

  @override
  String get totalLiquid => _monthlyReport?.totalLiquid.toMoney() ?? '';

  @override
  bool get isLoading => _isLoading;

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
