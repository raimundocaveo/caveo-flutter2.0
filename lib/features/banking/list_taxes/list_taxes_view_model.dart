import 'package:flutter/foundation.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../models/tax.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../taxes/models/overdue_taxes.dart';
import '../../taxes/use_cases/get_current_month_taxes_by_status_use_case.dart';
import '../../taxes/use_cases/get_overdue_statements_use_case.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_paid_payments_summary_use_case.dart';
import '../use_cases/get_provisioned_taxes_total_use_case.dart';
import '../use_cases/get_taxes_by_status_use_case.dart';
import '../use_cases/get_taxes_total_use_case.dart';
import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  TaxesListEnum _selectedSegment = TaxesListEnum.mesAtual;
  bool _isLoading = false;
  bool _isRecalculatingTaxes = false;
  int _totalPaidTaxesThisMonth = 0;
  int _totalPendingTaxesThisMonth = 0;
  DateTime _month = DateTime.now();
  int _missingToPay = 0;

  List<OverdueTaxes>? _overdueTaxes = [];
  List<OverdueTaxes>? _pendingTaxes = [];
  List<OverdueTaxes>? _paidTaxes = [];

  @override
  String get monthName => _month.monthName().capitalized();

  final GetOverdueTaxesUseCase getOverdueTaxesUseCase;
  final GetCurrentMonthTaxesByStatusUseCase getCurrentMonthTaxesUseCase;
  final GetProvisionedTaxesTotalUseCase getProvisionedTaxesTotalUseCase;
  final GetPaidPaymentsSummaryUseCase getPaidPaymentsSummaryUseCase;
  final GetTaxesTotalUseCase getTaxesTotalUseCase;
  final GetTaxesByStatusUseCase getTaxesByStatusUseCase;

  ListTaxexsViewModel({
    required this.getOverdueTaxesUseCase,
    required this.getCurrentMonthTaxesUseCase,
    required this.getProvisionedTaxesTotalUseCase,
    required this.getPaidPaymentsSummaryUseCase,
    required this.getTaxesTotalUseCase,
    required this.getTaxesByStatusUseCase,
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
  List<OverdueTaxes>? get overdueTaxes => _overdueTaxes;

  @override
  List<OverdueTaxes>? get pendingTaxes => _pendingTaxes;

  @override
  List<OverdueTaxes>? get paidTaxes => _paidTaxes;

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
    setLoadingState(true);
    getTaxList();
    setLoadingState(false);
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

  void getTaxList() {
    getTaxesByStatusUseCase.execute(
      status: TaxStatus.paid,
      success: (response) {
        final taxes = response['data'] as List<OverdueTaxes>;

        _paidTaxes = taxes;

        debugPrint('Paid taxes: $taxes');

        notifyListeners();
      },
      failure: (error) {
        setLoadingState(false);
        debugPrint('Error: $error');
      },
    );

    getTaxesTotalUseCase.execute(
      success: (response) {
        final total = response['total'];

        _totalPendingTaxesThisMonth = total.toInt();

        _updateMissingToPay();

        notifyListeners();
      },
      failure: (error) {
        setLoadingState(false);
        debugPrint('Error: $error');
      },
    );

    getCurrentMonthTaxesUseCase.execute(
      success: (invoices) {
        final taxes = invoices['data'] as List<OverdueTaxes>;

        _overdueTaxes =
            taxes.where((element) => element.status == 'VENCIDO').toList();

        _pendingTaxes =
            taxes.where((element) => element.status == 'PENDENTE').toList();

        notifyListeners();
      },
      failure: (error) {
        setLoadingState(false);
        debugPrint('Error: $error');
      },
    );

    getPaidPaymentsSummaryUseCase.execute(
      success: (response) {
        _totalPaidTaxesThisMonth = (response['total'] ?? 0).toDouble().toInt();

        _updateMissingToPay();

        notifyListeners();
      },
      failure: (error) {
        debugPrint('Error: $error');
      },
      onComplete: () {
        setLoadingState(false);
      },
    );
  }

  void _updateMissingToPay() {
    _missingToPay = _totalPendingTaxesThisMonth - _totalPaidTaxesThisMonth;
  }

  @override
  void updateMonth(DateTime month) {
    _month = month;
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);
    await fetchBankDetails();
    getTaxList();
  }

  Future<void> fetchBankDetails() async {
    final bankingRoutes = BankingRoutes();
    final getBankDetailsUseCase = GetBankAccountUseCase(routes: bankingRoutes);

    try {
      final bankInfo = await getBankDetailsUseCase.execute();
      debugPrint('Balance: ${bankInfo?.balance}');
    } on Exception catch (e) {
      debugPrint('Errodr: $e'); // #TODO: Handle error for fetching balances
    }
  }

  Future<void> fetchPaidTaxes() async {}

  Future<void> fetchMontlyPendingTaxesTotal() async {}

  Future<void> fetchMontlyTaxes() async {}

  Future<void> fetchPaidTaxesTotal() async {}
}
