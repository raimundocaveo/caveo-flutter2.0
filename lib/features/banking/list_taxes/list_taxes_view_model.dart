import 'package:flutter/foundation.dart';

import '../../taxes/models/overdue_taxes.dart';
import '../../taxes/use_cases/get_overdue_statements_use_case.dart';
import '../../taxes/use_cases/get_taxes_by_status_use_case.dart';
import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  TaxesListEnum _selectedSegment = TaxesListEnum.mesAtual;
  bool _isLoading = false;
  bool _isRecalculatingTaxes = false;

  List<OverdueTaxes>? _overdueTaxes = [];
  List<OverdueTaxes>? _pendingTaxes = [];

  final GetOverdueTaxesUseCase getOverdueTaxesUseCase;
  final GetTaxesByStatusUseCase getTaxesByStatusUseCase;

  ListTaxexsViewModel({
    required this.getOverdueTaxesUseCase,
    required this.getTaxesByStatusUseCase,
  });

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
  void onPressTax() {
    onTapTax?.call();
  }

  void getTaxList() {
    getTaxesByStatusUseCase.execute(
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
