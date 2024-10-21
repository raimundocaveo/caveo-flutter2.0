import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../models/month_taxes.dart';
import '../../../models/tax.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/utils/event_trigger.dart';
import '../components/selectable_tax_item/selectable_tax_item_view.dart';
import '../components/selectable_tax_item/selectable_tax_item_view_model.dart';
import '../components/tax_item/tax_item_view.dart';
import '../components/tax_item/tax_item_view_model.dart';
import '../use_cases/get_taxes_by_month_use_case.dart';
import '../use_cases/reissue_tax_bill_ticket_use_case.dart';
import '../use_cases/update_taxes_status_use_case.dart';
import 'month_taxes_view_controller.dart';

class MonthTaxesViewModel extends MonthTaxesProtocol {
  bool? _isLoading;
  bool? _isSelectable;
  MonthTaxes? _monthTaxes;
  DateTime _month = DateTime.now();
  TaxStatus _currentTaxStatus = TaxStatus.pending;
  bool _isTaxRecalculating = false;
  bool _hasExpiredTaxes = false;

  final List<Tax> _currentTaxList = [];
  final List<int> _selectedTaxesIds = [];

  final Localization l10n;
  final GetTaxesByMonthUseCaseProtocol getTaxesByMonthUseCase;
  final UpdateTaxesStatusUseCaseProtocol updateTaxesStatusUseCase;
  final ReissueTaxBillTicketUseCaseProtocol reissueTaxBillTicketUseCase;

  MonthTaxesViewModel({
    required this.l10n,
    required this.getTaxesByMonthUseCase,
    required this.updateTaxesStatusUseCase,
    required this.reissueTaxBillTicketUseCase,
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
  bool get hasExpiredTaxes => _hasExpiredTaxes;

  @override
  Color get statusColor => _monthTaxes!.statusColor;

  @override
  bool get anyTaxHaveBeenSelected => _selectedTaxesIds.isEmpty;

  @override
  bool get isTaxRecalculating => _isTaxRecalculating;

  @override
  DateTime get month => _month;

  @override
  String get totalTaxes => _monthTaxes?.total.toMoney() ?? '';

  @override
  String get totalPaidTaxes => _monthTaxes?.totalPaid.toMoney() ?? '';

  @override
  bool get hasSupportLink => _monthTaxes?.supportLink.isNotEmpty ?? false;

  @override
  String get totalPendingTaxes {
    final totalPending = _monthTaxes?.totalPending ?? 0.0;
    final totalOverdue = _monthTaxes?.totalOverdue ?? 0.0;

    return (totalPending + totalOverdue).toMoney();
  }

  @override
  String get totalWaitingTaxes => _monthTaxes?.totalWaiting.toMoney() ?? '';

  @override
  List<TaxItemViewModelProtocol> get taxesViewModels {
    return _currentTaxList.map((tax) {
      return TaxItemViewModel(tax: tax);
    }).toList();
  }

  @override
  List<SelectableTaxItemViewModelProtocol> get selectableTaxesViewModels {
    final viewModels =
        _monthTaxes?.taxes.where(_selectableTaxPredicate).map((tax) {
      return SelectableTaxItemViewModel(
          tax: tax, isSelected: _selectedTaxesIds.contains(tax.id));
    }).toList();

    return viewModels ?? [];
  }

  @override
  String get taxListTitle {
    if (_currentTaxStatus == TaxStatus.paid) {
      return l10n.monthTaxesPaidTaxesLabel;
    }

    if (_currentTaxStatus == TaxStatus.pending) {
      return l10n.monthTaxesOpenedTaxesLabel;
    }

    return l10n.monthTaxesWaitingTaxesLabel;
  }

  @override
  void didTapPaid() {
    _currentTaxStatus = TaxStatus.paid;
    _filterByTaxStatus();

    notifyListeners();
  }

  @override
  void didTapPending() {
    _currentTaxStatus = TaxStatus.pending;
    _filterByTaxStatus();

    notifyListeners();
  }

  @override
  void didTapWaiting() {
    _currentTaxStatus = TaxStatus.waiting;
    _filterByTaxStatus();

    notifyListeners();
  }

  void _filterByTaxStatus() {
    final filteredList = <Tax>[];

    if (_currentTaxStatus == TaxStatus.pending) {
      final pendingMonthTaxes =
          _monthTaxes?.taxes.where(_pendingTaxPredicate).toList() ?? [];
      filteredList.addAll(pendingMonthTaxes);
    } else {
      final monthTaxes =
          _monthTaxes?.taxes.where(_taxStatusPredicate).toList() ?? [];
      filteredList.addAll(monthTaxes);
    }

    _currentTaxList.clear();
    _currentTaxList.addAll(filteredList);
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
  void didTapSupportLink() {
    if (!hasSupportLink) return;
    EventTrigger.triggerEvent(event: Event.clicou_no_link_de_suporte_tributos);

    launchUrlString(_monthTaxes?.supportLink ?? '',
        mode: LaunchMode.externalApplication);
  }

  @override
  void getMonthTaxes() {
    _changeLoadingStatus(true);
    getTaxesByMonthUseCase.execute(
      year: _month.year.toString(),
      month: _month.month.toString(),
      success: (monthTaxes) {
        _monthTaxes = monthTaxes;
        _hasExpiredTaxes = monthTaxes.totalOverdue > 0;
        _currentTaxStatus = TaxStatus.pending;
        _filterByTaxStatus();
        EventTrigger.triggerEvent(event: Event.visualizou_impostos);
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
  void recalculateTaxes() {
    _changeRecalculatingStatus(true);

    reissueTaxBillTicketUseCase.execute(
      success: () {
        _changeRecalculatingStatus(false);
        _showRecalculatedTaxesAlert();
      },
      failure: (error) {
        onFailureGetMonthTaxes?.call(error.description);
        _changeRecalculatingStatus(false);
      },
    );
  }

  @override
  bool verifyCurrentStatus(TaxStatus taxstatus) {
    return _currentTaxStatus == taxstatus;
  }

  @override
  Future<void> onRefresh() async {
    getMonthTaxes();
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

  bool _taxStatusPredicate(Tax tax) {
    return tax.status == _currentTaxStatus;
  }

  bool _pendingTaxPredicate(Tax tax) {
    return tax.status == TaxStatus.expired || tax.status == TaxStatus.pending;
  }

  bool _selectableTaxPredicate(Tax tax) {
    return tax.status == TaxStatus.pending;
  }

  void _changeRecalculatingStatus(bool isRecalculating) {
    _isTaxRecalculating = isRecalculating;
    notifyListeners();
  }

  void _showRecalculatedTaxesAlert() {
    onShowRecalculatedTaxesAlert?.call();
  }
  
  @override
  void tapExpiredTaxes() {
    onTapExpiredTaxes?.call();
  }
}
