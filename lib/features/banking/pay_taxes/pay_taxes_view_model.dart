import 'package:flutter/foundation.dart';

import '../../../support/extensions/double_formatter.dart';
import '../use_cases/get_payment_summary_use_case.dart';
import 'pay_taxes_view_controller.dart';

class PayTaxesViewModel extends PayTaxesProtocol {
  bool _isLoading = false;
  bool _isConfirmingPayment = false;

  num _dasTotal = 0;
  num _inssTotal = 0;
  num _totalPayment = 0;
  num _totalBalanceAfterPayment = 0;

  final GetPaymentSummaryUseCase getPaymentSummaryUseCase;

  PayTaxesViewModel({
    required this.getPaymentSummaryUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isConfirmingPayment => _isConfirmingPayment;

  @override
  String get dasTotal => _dasTotal.toDouble().toMoney();

  @override
  String get inssTotal => _inssTotal.toDouble().toMoney();

  @override
  String get totalPayment => _totalPayment.toDouble().toMoney();

  @override
  String get totalBalanceAfterPayment =>
      _totalBalanceAfterPayment.toDouble().toMoney();

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setConfirmingPaymentState(bool isConfirmingPayment) {
    _isConfirmingPayment = isConfirmingPayment;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    setLoadingState(true);
    await Future.delayed(const Duration(seconds: 2));
    setLoadingState(false);
  }

  @override
  Future<void> confirmPayment() async {
    setConfirmingPaymentState(true);
    await Future.delayed(const Duration(seconds: 2));
    onTapContinue?.call();
    setConfirmingPaymentState(false);
  }

  void getPaymentSummary() {
    setLoadingState(true);

    getPaymentSummaryUseCase.execute(
      success: (paymentSummary) {
        _dasTotal = paymentSummary['das'] as num;
        _inssTotal = paymentSummary['inss'] as num;
        _totalPayment = paymentSummary['total'] as num;
        _totalBalanceAfterPayment = paymentSummary['totalBalance'] as num;

        setLoadingState(false);
      },
      failure: (error) {
        debugPrint('Error: $error');

        setLoadingState(false);
      },
    );
  }

  @override
  Future<void> loadContent() async {
    getPaymentSummary();
  }
}
