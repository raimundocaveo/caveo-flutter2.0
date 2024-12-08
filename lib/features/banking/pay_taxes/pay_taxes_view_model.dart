import 'package:flutter/foundation.dart';

import '../use_cases/get_payment_summary_use_case.dart';
import 'pay_taxes_view_controller.dart';

class PayTaxesViewModel extends PayTaxesProtocol {
  bool _isLoading = false;
  bool _isConfirmingPayment = false;

  String _dasTotal = 'R\$ 0,00';
  String _inssTotal = 'R\$ 0,00';
  String _totalPayment = 'R\$ 0,00';
  String _totalBalanceAfterPayment = 'R\$ 0,00';

  final GetPaymentSummaryUseCase getPaymentSummaryUseCase;

  PayTaxesViewModel({
    required this.getPaymentSummaryUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isConfirmingPayment => _isConfirmingPayment;

  @override
  String get dasTotal => _dasTotal;

  @override
  String get inssTotal => _inssTotal;

  @override
  String get totalPayment => _totalPayment;

  @override
  String get totalBalanceAfterPayment => _totalBalanceAfterPayment;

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
        _dasTotal = paymentSummary['das'];
        _inssTotal = paymentSummary['inss'];
        _totalPayment = paymentSummary['total'];
        _totalBalanceAfterPayment = paymentSummary['totalBalance'];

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
