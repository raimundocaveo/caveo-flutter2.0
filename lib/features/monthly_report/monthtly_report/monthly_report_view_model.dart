import 'dart:ui';

import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/styles/application_colors.dart';
import '../models/monthly_report.dart';
import '../uses_case/monthly_report_use_case.dart';
import 'monthly_report_view_controller.dart';

class MonthlyReportViewModel extends MonthlyReportProtocol {
  final MonthlyReportUseCaseProtocol monthlyReportUseCase;
  MonthlyReport _monthlyReport = MonthlyReport.mock();
  bool _isLoading = true;
  String _historyLabel = 'Histórico de receita';
  int _listViewLenght = 0;
  int flag = 1;
  int colorFlag = 0;

  DateTime _date = DateTime.now();

  MonthlyReportViewModel({required this.monthlyReportUseCase});

  @override
  String get year => _monthlyReport.year;

  @override
  String get month => _date.monthName().capitalized();

  @override
  String get dividends => _monthlyReport.dividends.toMoney();

  @override
  String get proLabore => _monthlyReport.proLabore.toMoney();

  @override
  String get totalExpenses => _monthlyReport.totalExpenses.toMoney();

  @override
  String get totalInvoice => _monthlyReport.totalLiquid.toMoney();

  @override
  void getMonthlyReport() {
    _changeLoadingStatus(true);
    monthlyReportUseCase.execute(
      month: _date.month.toString(),
      year: _date.year.toString(),
      success: (report) {
        _monthlyReport = report;
        _changeLoadingStatus(false);
        _listViewLenght = _monthlyReport.revenue.clients.length;
      },
      failure: (error) {},
    );
  }

  @override
  String get totalLiquid => _monthlyReport.revenue.total.toMoney();

  @override
  bool get isLoading => _isLoading;

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  String get historyLabel => _historyLabel;

  @override
  void didTapExpenses() {
    flag = 3;
    colorFlag = 2;
    _historyLabel = 'Histórico de despesas';
    _listViewLenght = 1;

    notifyListeners();
  }

  @override
  void didTapRevenue() {
    flag = 1;
    colorFlag = 0;
    _historyLabel = 'Histórico de receita';
    _listViewLenght = _monthlyReport.revenue.clients.length;

    notifyListeners();
  }

  @override
  void didTapTax() {
    flag = 2;
    colorFlag = 1;
    _historyLabel = 'Histórico de tributos';
    _listViewLenght = _monthlyReport.taxes.types.length;
    notifyListeners();
  }

  @override
  String percentItemListViewt(int index) {
    if (flag == 1) {
      final valueClient = _monthlyReport.revenue.clients[index].value;
      final total = _monthlyReport.revenue.total;
      final result = ((valueClient / total) * 100);
      return '${result.toStringAsFixed(2)}% ';
    }
    if (flag == 2) {
      final valueClient = _monthlyReport.taxes.types[index].value;
      final total = _monthlyReport.taxes.total;
      final result = ((valueClient / total) * 100);
      return '${result.toStringAsFixed(2)}% ';
    }
    return '100%';
  }

  @override
  String titleItemListViewt(int index) {
    if (flag == 1) {
      return _monthlyReport.revenue.clients[index].name;
    }
    if (flag == 2) {
      return _monthlyReport.taxes.types[index].name;
    }

    return 'Assinatura';
  }

  @override
  String valueItemListView(int index) {
    if (flag == 1) {
      return _monthlyReport.revenue.clients[index].value.toMoney();
    }
    if (flag == 2) {
      return _monthlyReport.taxes.types[index].value.toMoney();
    }

    return _monthlyReport.totalExpenses.toMoney();
  }

  @override
  int get listViewLength => _listViewLenght;

  @override
  String get totalTaxes => _monthlyReport.taxes.total.toMoney();

  @override
  Color get accentColor {
    if (colorFlag == 0) return ApplicationColors.green;

    if (colorFlag == 1) return ApplicationColors.baseBlue02;

    return ApplicationColors.lightRed;
  }

  @override
  int get accentColorInt {
    return colorFlag;
  }

  @override
  void didTapSelectMonth() {
    onTapSelectMonth?.call();
  }

  @override
  void selectDate(DateTime date) {
    _date = date;
    getMonthlyReport();
  }

  @override
  String getYear() {
    return _monthlyReport.year;
  }
}
