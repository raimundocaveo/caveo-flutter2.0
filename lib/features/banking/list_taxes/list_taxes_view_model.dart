import 'package:flutter/foundation.dart';

import '../../../support/extensions/double_formatter.dart';
import '../../taxes/models/overdue_taxes.dart';
import '../../taxes/use_cases/get_current_month_taxes_by_status_use_case.dart';
import '../../taxes/use_cases/get_overdue_statements_use_case.dart';
import '../models/provisioned_taxes.dart';
import '../use_cases/get_provisioned_taxes_total_use_case.dart';
import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  TaxesListEnum _selectedSegment = TaxesListEnum.mesAtual;
  bool _isLoading = false;
  bool _isRecalculatingTaxes = false;
  String _totalProvisionedTaxes = 'R\$0,00';

  List<OverdueTaxes>? _overdueTaxes = [];
  List<OverdueTaxes>? _pendingTaxes = [];
  List<ProvisionedTaxes>? _provisionedTaxes = [];

  final GetOverdueTaxesUseCase getOverdueTaxesUseCase;
  final GetCurrentMonthTaxesByStatusUseCase getCurrentMonthTaxesUseCase;
  final GetProvisionedTaxesTotalUseCase getProvisionedTaxesTotalUseCase;

  ListTaxexsViewModel({
    required this.getOverdueTaxesUseCase,
    required this.getCurrentMonthTaxesUseCase,
    required this.getProvisionedTaxesTotalUseCase,
  });

  @override
  String get totalProvisionedTaxes => _totalProvisionedTaxes;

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
  List<ProvisionedTaxes>? get provisionedTaxes => _provisionedTaxes;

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

  void getTaxList() {
    getProvisionedTaxesTotalUseCase.execute(
      success: (response) {
        final taxes = (response['data'] as List<dynamic>)
            .map((item) => ProvisionedTaxes.fromMap(item))
            .toList();

        _provisionedTaxes = taxes;

        _totalProvisionedTaxes = (response['total'] as double).toMoney();
      },
      failure: (error) {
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

        setLoadingState(false);
      },
      failure: (error) {
        setLoadingState(false);
        debugPrint('Error: $error');
      },
    );
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);
    getTaxList();
  }
}
