import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../models/tax.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../taxes/use_cases/get_current_month_taxes_by_status_use_case.dart';
import '../../taxes/use_cases/get_overdue_statements_use_case.dart';
import '../models/taxes.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_paid_payments_summary_use_case.dart';
import '../use_cases/get_provisioned_taxes_total_use_case.dart';
import '../use_cases/get_taxes_by_status_use_case.dart';
import '../use_cases/get_taxes_total_use_case.dart';
import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  Timer? _bankDetailsPollingTimer;

  TaxesListEnum _selectedSegment = TaxesListEnum.mesAtual;
  bool _isLoading = false;
  bool _isRecalculatingTaxes = false;
  int _totalPaidTaxesThisMonth = 0;
  int _totalPendingTaxesThisMonth = 0;
  DateTime _month = DateTime.now();
  int _missingToPay = 0;
  num _balance = 0;

  List<BankingTaxes>? _overdueTaxes = [];
  List<BankingTaxes>? _pendingTaxes = [];
  List<BankingTaxes>? _paidTaxes = [];

  @override
  String get monthName => _month.monthName().capitalized();

  @override
  String get balance => _balance.toDouble().toMoney();

  final GetOverdueTaxesUseCase getOverdueTaxesUseCase;
  final GetCurrentMonthTaxesByStatusUseCase getCurrentMonthTaxesUseCase;
  final GetProvisionedTaxesTotalUseCase getProvisionedTaxesTotalUseCase;
  final GetPaidPaymentsSummaryUseCase getPaidPaymentsSummaryUseCase;
  final GetTaxesTotalUseCase getTaxesTotalUseCase;
  final GetTaxesByStatusUseCase getTaxesByStatusUseCase;
  final GetBankAccountUseCase getBankDetailsUseCase;

  ListTaxexsViewModel({
    required this.getOverdueTaxesUseCase,
    required this.getCurrentMonthTaxesUseCase,
    required this.getProvisionedTaxesTotalUseCase,
    required this.getPaidPaymentsSummaryUseCase,
    required this.getTaxesTotalUseCase,
    required this.getTaxesByStatusUseCase,
    required this.getBankDetailsUseCase,
  });

  @override
  String get totalPaidTaxesThisMonth =>
      _totalPaidTaxesThisMonth.toDouble().toMoney();

  @override
  String get totalPendingTaxesThisMonth =>
      _totalPendingTaxesThisMonth.toDouble().toMoney();

  @override
  String get missingToPay => _missingToPay.toDouble().toMoney();

  @override
  TaxesListEnum get selectedSegment => _selectedSegment;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isRecalculatingTaxes => _isRecalculatingTaxes;

  @override
  List<BankingTaxes>? get overdueTaxes => _overdueTaxes;

  @override
  List<BankingTaxes>? get pendingTaxes => _pendingTaxes;

  @override
  List<BankingTaxes>? get paidTaxes => _paidTaxes;

  @override
  void setSelectedSegment(TaxesListEnum value) {
    _selectedSegment = value;
    notifyListeners();
  }

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setIsRecalculatingTaxes(bool isRecalculatingTaxes) {
    _isRecalculatingTaxes = isRecalculatingTaxes;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    await loadContent();
  }

  @override
  Future<void> onPressRecalculatingTaxes() async {
    setIsRecalculatingTaxes(true);
    await Future.delayed(const Duration(seconds: 2));
    setIsRecalculatingTaxes(false);
  }

  @override
  void onPressPayingTaxes() {
    onTapTaxes?.call();
  }

  @override
  void onPressTax(int taxId) {
    onTapTax?.call(taxId);
  }

  @override
  void onTapSelectMonth() {
    onTapMonthSelector?.call(_month);
  }

  @override
  void updateMonth(DateTime month) {
    _month = month;
  }

  @override
  void dispose() {
    _bankDetailsPollingTimer?.cancel();
    super.dispose();
  }

  void startBankDetailsPolling() {
    _bankDetailsPollingTimer?.cancel();
    _bankDetailsPollingTimer = Timer.periodic(
      const Duration(seconds: 20),
      (Timer timer) async {
        debugPrint('Polling Bank Details');
        await fetchBankDetails();
        notifyListeners();
      },
    );
  }

  void stopBankDetailsPolling() {
    _bankDetailsPollingTimer?.cancel();
    _bankDetailsPollingTimer = null;
  }

  @override
  Future<void> loadContent() async {
    startBankDetailsPolling();

    setLoadingState(true);

    await fetchBankDetails();
    await fetchPaidTaxes();
    await fetchPendingTaxes();
    await fetchOverdueTaxes();
    await fetchMontlyPendingTaxesTotal();
    await fetchPaidTaxesTotal();
    
    _missingToPay = _totalPendingTaxesThisMonth - _totalPaidTaxesThisMonth;

    if (_overdueTaxes?.isNotEmpty == true) {
      setSelectedSegment(TaxesListEnum.vencidos);
    } else {
      setSelectedSegment(TaxesListEnum.mesAtual);
    }

    setLoadingState(false);
  }

  Future<void> fetchBankDetails() async {
    try {
      final bankInfo = await getBankDetailsUseCase.execute();
      _balance = bankInfo?.balance ?? 0;
    } on Exception catch (e) {
      debugPrint('Error Bank Info: $e'); // #TODO: Handle error for fetching balances
    }
  }

  Future<void> fetchPaidTaxes() async {
    try {
      final taxes = await getTaxesByStatusUseCase.execute(status: TaxStatus.paid);
      _paidTaxes = taxes;
    } on Exception catch (e) {
      debugPrint('Error Paid: $e'); // #TODO: Handle error for fetching paid taxes
    }
  }

  Future<void> fetchPendingTaxes() async {
    try {
      final taxes = await getTaxesByStatusUseCase.execute(status: TaxStatus.pending);
      _pendingTaxes = taxes;
    } on Exception catch (e) {
      debugPrint('Error Pending: $e'); // #TODO: Handle error for fetching pending taxes
    }
  }

  Future<void> fetchOverdueTaxes() async {
    try {
      final taxes = await getTaxesByStatusUseCase.execute(status: TaxStatus.expired);
      _overdueTaxes = taxes;
    } on Exception catch (e) {
      debugPrint('Error Overdue: $e'); // #TODO: Handle error for fetching overdue taxes
    }
  }

  Future<void> fetchMontlyPendingTaxesTotal() async {
    try {
      final response = await getTaxesTotalUseCase.execute();
      _totalPendingTaxesThisMonth = response.toInt();
    } on Exception catch (e) {
      debugPrint('Error Total Pending: $e'); // #TODO: Handle error for fetching pending taxes
    }
  }

  Future<void> fetchPaidTaxesTotal() async {
    try {
      final response = await getPaidPaymentsSummaryUseCase.execute();
      _totalPaidTaxesThisMonth = response.toInt();
    } on Exception catch (e) {
      debugPrint('Error Total Paid Monthly: $e'); // #TODO: Handle error for fetching paid taxes total
    }
  }
}
