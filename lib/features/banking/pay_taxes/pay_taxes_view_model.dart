import 'package:flutter/foundation.dart';

import '../../../support/extensions/double_formatter.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_payment_summary_use_case.dart';
import 'pay_taxes_view_controller.dart';

class PayTaxesViewModel extends PayTaxesProtocol {
  bool _isLoading = false;
  bool _isConfirmingPayment = false;
  num _balance = 0;

  num _dasTotal = 0;
  num _inssTotal = 0;
  num _totalPayment = 0;
  num _totalBalanceAfterPayment = 0;

  final GetPaymentSummaryUseCase getPaymentSummaryUseCase;
  final GetBankAccountUseCase getBankDetailsUseCase;

  PayTaxesViewModel({
    required this.getPaymentSummaryUseCase,
    required this.getBankDetailsUseCase,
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
    await loadContent();
  }

  @override
  Future<void> confirmPayment() async {
    setConfirmingPaymentState(true);
    await Future.delayed(const Duration(seconds: 2));
    onTapContinue?.call();
    setConfirmingPaymentState(false);
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    await fetchBalance();
    await fetchPaymentSummary();

    _totalBalanceAfterPayment = _balance - _totalPayment;

    setLoadingState(false);
  }

  Future<void> fetchBalance() async {
    try {
      final bankInfo = await getBankDetailsUseCase.execute();
      _balance = bankInfo?.balance ?? 0;
    } on Exception catch (e) {
      debugPrint('Error Bank Info: $e'); // #TODO: Handle error for fetching balances
    }
  }

  Future<void> fetchPaymentSummary() async {
    try {
      final paymentSummary = await getPaymentSummaryUseCase.execute();
      _dasTotal = paymentSummary.das;
      _inssTotal = paymentSummary.inss;
      _totalPayment = _dasTotal + _inssTotal;
    } on Exception catch (e) {
      debugPrint('Error Payment Summary: $e'); // #TODO: Handle error for fetching payment summary
    }
  }
}
