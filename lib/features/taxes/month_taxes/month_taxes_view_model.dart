import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../../../models/month_taxes.dart';
import '../../../models/tax.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../components/month_tax_total/month_tax_total_view.dart';
import '../components/month_tax_total/month_tax_total_view_model.dart';
import '../components/selectable_tax_item/selectable_tax_item_view.dart';
import '../components/selectable_tax_item/selectable_tax_item_view_model.dart';
import '../components/tax_item/tax_item_view.dart';
import '../components/tax_item/tax_item_view_model.dart';
import '../use_cases/get_taxes_by_month_use_case.dart';
import '../use_cases/update_taxes_status_use_case.dart';
import 'month_taxes_view_controller.dart';

class MonthTaxesViewModel extends MonthTaxesProtocol {
  bool _isLoading;
  bool _isSelectable;
  MonthTaxes _monthTaxes;
  DateTime _month = DateTime.now();
  final List<int> _selectedTaxesIds = [];

  final GetTaxesByMonthUseCaseProtocol getTaxesByMonthUseCase;
  final UpdateTaxesStatusUseCaseProtocol updateTaxesStatusUseCase;

  MonthTaxesViewModel({
    @required this.getTaxesByMonthUseCase,
    @required this.updateTaxesStatusUseCase,
  });

  @override
  String get year => _month.year.toString();

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  String get monthName => _month.monthName().capitalized();

  @override
  bool get isSelectable => _isSelectable ?? false;

  @override
  Color get statusColor => _monthTaxes.statusColor;

  @override
  bool get anyTaxHaveBeenSelected => _selectedTaxesIds.isEmpty;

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
  List<SelectableTaxItemViewModelProtocol> get selectableTaxesViewModels {
    final viewModels = _monthTaxes?.taxes?.where(_selectableTaxPredicate)?.map((tax) {
      return SelectableTaxItemViewModel(tax: tax, isSelected: _selectedTaxesIds.contains(tax.id));
    })?.toList();

    return viewModels ?? [];
  }

  @override
  void didTapCancel() {
    _isSelectable = false;
    notifyListeners();
  }

  @override
  void didTapTax(String id) {
    onTapTax?.call(id);
  }

  @override
  void didTapMonthSelector() {
    onTapMonthSelector?.call(_month);
  }

  @override
  void didTapUpdateStatus() {
    _selectedTaxesIds.clear();
    _isSelectable = !isSelectable;
    notifyListeners();
  }

  @override
  void didSelectTax(int taxId) {
    if (_selectedTaxesIds.contains(taxId)) {
      _selectedTaxesIds.remove(taxId);
    } else {
      _selectedTaxesIds.add(taxId);
    }
    notifyListeners();
  }

  @override
  void didTapSaveStatusUpdate() {
    onTapSaveStatusUpdate?.call();
  }

  @override
  void getMonthTaxes() {
    _changeLoadingStatus(true);
    getTaxesByMonthUseCase.execute(
      year: _month.year.toString(),
      month: _month.month.toString(),
      success: (monthTaxes) {
        _monthTaxes = monthTaxes;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        if (error.isSubscriptionActive) {
          onFailureGetMonthTaxes?.call(error.description);
          _changeLoadingStatus(false);
        } else {
          verifySubscription?.call(error.isSubscriptionActive);
        }
      },
    );
  }

  @override
  void updateTaxesStatus() {
    _changeLoadingStatus(true);
    updateTaxesStatusUseCase.execute(
      success: () {
        getMonthTaxes();
        _isSelectable = false;
      },
      taxesIds: _selectedTaxesIds,
      failure: (error) {
        onFailureUpdateTaxesStatus?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  @override
  void updateMonth(DateTime month) {
    _month = month;
    getMonthTaxes();
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  bool _selectableTaxPredicate(Tax tax) {
    return tax.status == TaxStatus.pending;
  }

  @override
  Future<void> onRefresh() async {
    getMonthTaxes();
  }
}
