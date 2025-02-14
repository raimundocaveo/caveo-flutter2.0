import 'package:dio/dio.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../support/extensions/double_formatter.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_payment_summary_use_case.dart';
import '../use_cases/pay_banking_taxes_use_case.dart';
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
  final PayBankingTaxesUseCase payBankingTaxesUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;

  PayTaxesViewModel({
    required this.getPaymentSummaryUseCase,
    required this.getBankDetailsUseCase,
    required this.payBankingTaxesUseCase,
    required this.getBankAccountStatusUseCase,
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
    
    await payTaxes();

    setConfirmingPaymentState(false);
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    await getAccountBalance();
    await fetchPaymentSummary();

    _totalBalanceAfterPayment = _balance - _totalPayment;

    setLoadingState(false);
  }

  Future<void> getAccountBalance() async {
    try {
      final balance = await getBankAccountStatusUseCase.getAccountBalance();
      _balance = balance;
    } on Error catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
    } on DioException catch (e, stackTrace) {
      final errorMessage = e.response?.data['message'];

      await Sentry.captureException(errorMessage ?? 'Error getting account balance', stackTrace: stackTrace);
    }
  }

  Future<void> fetchPaymentSummary() async {
    try {
      final paymentSummary = await getPaymentSummaryUseCase.execute();
      _dasTotal = paymentSummary.das;
      _inssTotal = paymentSummary.inss;
      _totalPayment = _dasTotal + _inssTotal;
    } on DioException catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }

  Future<void> payTaxes() async {
    try {
      onTapContinue?.call();
    } on DioException catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }
}
