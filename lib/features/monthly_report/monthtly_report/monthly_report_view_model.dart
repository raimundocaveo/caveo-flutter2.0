import 'dart:ui';


import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../design-system/tokens.dart';
import '../../../localization/localization.dart';
import '../../../support/enums/state_report.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../models/monthly_report.dart';
import '../uses_case/monthly_report_use_case.dart';
import 'monthly_report_view_controller.dart';

class MonthlyReportViewModel extends MonthlyReportProtocol {
  /// Private Properties
  bool? _isLoading;
  final currentDate = DateTime.now();
  MonthlyReport _monthlyReport = MonthlyReport.mock();
  StateReport _reportDescriptionType = StateReport.revenue;

  /// Public Properties
  final Localization l10n;
  final MonthlyReportUseCaseProtocol monthlyReportUseCase;

  /// Init
  MonthlyReportViewModel({required this.l10n, required this.monthlyReportUseCase});

  /// MonthlyReportViewModelProtocol - Getters
  @override
  bool get isLoading => _isLoading ?? true;

  @override
  String get year => _monthlyReport.year;

  @override
  String get month => DateTime(currentDate.year, int.parse(_monthlyReport.month)).monthName().capitalized();

  @override
  String get dividends => _monthlyReport.dividends.toMoney();

  @override
  String get proLabore => _monthlyReport.proLabore.toMoney();

  @override
  String get totalExpenses => _monthlyReport.totalExpenses.toMoney();

  @override
  String get totalInvoice => _monthlyReport.totalLiquid.toMoney();

  @override
  String get totalLiquid => _monthlyReport.revenue.total.toMoney();

  @override
  String get totalTaxes => _monthlyReport.taxes.total.toMoney();

  @override
  DateTime get previousDate {
    return DateTime(currentDate.year, currentDate.month - 1, currentDate.day);
  }

  @override
  int get listViewLength {
    var listLenght = 1;

    if (_reportDescriptionType == StateReport.revenue) {
      listLenght = _monthlyReport.revenue.clients.length;
    }

    if (_reportDescriptionType == StateReport.taxes) {
      listLenght = _monthlyReport.taxes.types.length;
    }

    return listLenght;
  }

  @override
  Color get accentColor {
    if (_reportDescriptionType == StateReport.revenue) {
      return Tokens.colors.success.s600;
    }

    if (_reportDescriptionType == StateReport.taxes) {
      return Tokens.colors.brand.s700;
    }

    return Tokens.colors.error.s500;
  }

  @override
  String get historyLabel {
    if (_reportDescriptionType == StateReport.revenue) {
      return l10n.monthlyReportHistoryAvenueTitle;
    }

    if (_reportDescriptionType == StateReport.taxes) {
      return l10n.monthlyReportHistoryTaxesTitle;
    }

    return l10n.monthlyReportHistoryExpensesTitle;
  }

  /// MonthlyReportViewModelProtocol - Functions
  @override
  void getMonthlyReport([String? month, String? year]) {
    _changeLoadingStatus(true);
    monthlyReportUseCase.execute(
      month: month ?? previousDate.month.toString(),
      year: year ?? previousDate.year.toString(),
      success: (report) {
        _monthlyReport = report;
        _changeLoadingStatus(false);
      },
      failure: (error) async{
                await Sentry.captureException(error);
        onFailureGetReport?.call(error.description);
      },
    );
  }

  @override
  void didTapRevenue() {
    _reportDescriptionType = StateReport.revenue;
    notifyListeners();
  }

  @override
  void didTapTax() {
    _reportDescriptionType = StateReport.taxes;
    notifyListeners();
  }

  @override
  void didTapExpenses() {
    _reportDescriptionType = StateReport.expenses;
    notifyListeners();
  }

  @override
  String percentItemListView(int index) {
    var amount = 1.0;
    var partial = 1.0;
    var percent = 100.0;

    if (_reportDescriptionType == StateReport.revenue) {
      return '';
    }
    if (_reportDescriptionType == StateReport.expenses) {
      return '';
    }
    if (_reportDescriptionType == StateReport.taxes) {
      partial = _monthlyReport.taxes.types[index].value;
      amount = _monthlyReport.taxes.total;
    }

    percent = (partial / amount) * 100;

    return '${percent.toStringAsFixed(2)}% ';
  }

  @override
  String titleItemListViewt(int index) {
    if (_reportDescriptionType == StateReport.revenue) {
      return _monthlyReport.revenue.clients[index].name;
    }
    if (_reportDescriptionType == StateReport.taxes) {
      return _monthlyReport.taxes.types[index].name;
    }

    return l10n.signatureTitle;
  }

  @override
  String amountItemListView(int index) {
    if (_reportDescriptionType == StateReport.revenue) {
      return _monthlyReport.revenue.clients[index].value.toMoney();
    }
    if (_reportDescriptionType == StateReport.taxes) {
      return _monthlyReport.taxes.types[index].value.toMoney();
    }

    return _monthlyReport.totalExpenses.toMoney();
  }

  @override
  void didTapSelectMonth() {
    onTapSelectMonth?.call();
  }

  @override
  void selectDate(DateTime date) {
    getMonthlyReport(date.month.toString(), date.year.toString());
  }

  /// Private function
  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
