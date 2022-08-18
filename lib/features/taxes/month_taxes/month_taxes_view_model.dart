import 'package:flutter/painting.dart';

import '../../../models/month_taxes.dart';
import '../../../models/tax.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../components/month_tax_total/month_tax_total_view.dart';
import '../components/month_tax_total/month_tax_total_view_model.dart';
import '../components/tax_item/tax_item_view.dart';
import '../components/tax_item/tax_item_view_model.dart';
import '../use_cases/get_taxes_by_month_use_case.dart';
import 'month_taxes_view_controller.dart';

class MonthTaxesViewModel extends MonthTaxesProtocol {
  bool _isLoading;
  MonthTaxes _monthTaxes;
  DateTime _month = DateTime.now();

  final GetTaxesByMonthUseCaseProtocol getTaxesByMonthUseCase;

  MonthTaxesViewModel({this.getTaxesByMonthUseCase});

  @override
  String get year => _month.year.toString();

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  String get monthName => _month.monthName().capitalized();

  @override
  Color get statusColor => _monthTaxes.statusColor;

  @override
  String get monthStatus => _monthTaxes.statusName;

  @override
  DateTime get month => _month;

  @override
  List<TaxItemViewModelProtocol> get taxesViewModels {
    final viewModels = _monthTaxes?.taxes?.map((tax) {
      return TaxItemViewModel(tax: tax);
    })?.toList();

    return viewModels ?? [];
  }

  @override
  MonthTaxTotalViewModelProtocol get totalTaxesViewModel {
    return MonthTaxTotalViewModel(total: _monthTaxes.total);
  }

  @override
  MonthTaxTotalViewModelProtocol get totalTaxesPaidViewModel {
    return MonthTaxTotalViewModel(total: _monthTaxes.totalPaid);
  }

  @override
  MonthTaxTotalViewModelProtocol get totalTaxesUnpaidViewModel {
    return MonthTaxTotalViewModel(total: _monthTaxes.totalPending + _monthTaxes.totalOverdue);
  }

  @override
  MonthTaxTotalViewModelProtocol get totalWaitingViewModel {
    return MonthTaxTotalViewModel(total: _monthTaxes.totalWaiting);
  }

  @override
  void didTapTax(Tax tax) {
    onTapTax?.call(tax);
  }

  @override
  void didTapMonthSelector() {
    onTapMonthSelector?.call(_month);
  }

  @override
  void didTapUpdateStatus() {
    // TODO: implement didTapUpdateStatus
  }

  @override
  void getMonthTaxes() {
    _changeLoadingStatus();
    getTaxesByMonthUseCase.execute(
      year: _month.year.toString(),
      month: _month.month.toString(),
      success: (monthTaxes) {
        _monthTaxes = monthTaxes;
        _changeLoadingStatus();
      },
      failure: (error) {
        onFailureGetMonthTaxes?.call(error.description);
        _changeLoadingStatus();
      },
    );
  }

  void _changeLoadingStatus() {
    _isLoading = !isLoading;
    notifyListeners();
  }

  @override
  void updateMonth(DateTime month) {
    _month = month;
    getMonthTaxes();
  }
}
