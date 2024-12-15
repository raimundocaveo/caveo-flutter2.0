import 'package:flutter/material.dart';

import '../../../support/extensions/double_formatter.dart';
import '../use_cases/get_paid_payments_summary_use_case.dart';
import 'pay_taxes_confirmation_view_controller.dart';

class PayTaxesConfirmationViewModel extends PayTaxesConfirmationProtocol {
  bool _isLoading = false;
  num _totalPaid = 0;
  late final bool isMultiple;

  final GetPaidPaymentsSummaryUseCase getPaidPaymentsSummaryUseCase;

  PayTaxesConfirmationViewModel({
    required this.getPaidPaymentsSummaryUseCase,
    required this.isMultiple,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  String get totalPaid => _totalPaid.toDouble().toMoney();

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    await loadContent();
    debugPrint('Reloaded, $isMultiple');
  }

  @override
  void onTapNext() {
    onTapContinue?.call();
  }

  Future<void> getPaidPaymentsSummary() async {
    final response = await getPaidPaymentsSummaryUseCase.execute();
    _totalPaid = response.toInt();
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);
    await getPaidPaymentsSummary();
    setLoadingState(false);
  }
}
