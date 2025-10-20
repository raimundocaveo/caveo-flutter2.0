import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../support/extensions/double_formatter.dart';
import '../models/taxes.dart';
import '../use_cases/get_all_taxes_use_case.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_payment_summary_use_case.dart';
import '../use_cases/pay_banking_taxes_use_case.dart';
import 'pay_taxes_view_controller.dart';

class PayTaxesViewModel extends PayTaxesProtocol {
  bool _isLoading = false;
  bool _isConfirmingPayment = false;
  num _balance = 0;
  num _totalPayment = 0;
  num _totalBalanceAfterPayment = 0;

  final Map<String, num> _totals = {};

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
  String get totalPayment => _totalPayment.toDouble().toMoney();

  @override
  List<Map<String, String>> get taxTotals => _totals.entries
      .map((entry) => {
            'label': entry.key.toUpperCase(),
            'value': entry.value.toDouble().toMoney(),
          })
      .toList();

  @override
  String get totalBalanceAfterPayment =>
      _totalBalanceAfterPayment.toDouble().toMoney();

  String getTaxTotal(String tax) => (_totals[tax] ?? 0).toDouble().toMoney();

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
    
    await payPendingTaxes();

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
      debugPrintStack(stackTrace: stackTrace);
    } on DioException catch (e, stackTrace) {
      final errorMessage = e.response?.data['message'];
      debugPrint('DioException: $errorMessage');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }

  Future<void> fetchPaymentSummary() async {
  try {
    final paymentSummary = await getPaymentSummaryUseCase.execute();

    _totals.clear();

    final summaryData = {
      'das': paymentSummary.das,
      'inss': paymentSummary.inss,
      'csll': paymentSummary.csll,
      'irpj': paymentSummary.irpj,
      'irrf': paymentSummary.irrf,
      'iss': paymentSummary.iss,
      'cofins': paymentSummary.cofins,
      'pis': paymentSummary.pis,
      'tfe': paymentSummary.tfe,
    };

    summaryData.forEach((key, value) {
      if (value != 0) {
        _totals[key] = value;
      }
    });

    _totalPayment = _totals.values.fold(0, (sum, value) => sum + value);
  } on DioException catch (e, stackTrace) {
    debugPrintStack(stackTrace: stackTrace);
    await Sentry.captureException(e, stackTrace: stackTrace);
  }
}

  
  Future<void> payPendingTaxes() async {
    final response = await GetAllTaxesUseCase(routes: BankingRoutes()).execute();

    final pendingTaxes = _filterTaxesByStatus(response, [BankingTaxStatus.pending, BankingTaxStatus.expired]);

    final pendingTaxesIds = pendingTaxes.map((tax) => tax.id).toList();

    try {
      final balance = await getBankAccountStatusUseCase.getAccountBalance();

      final totalPayment = pendingTaxes.fold<num>(0, (previousValue, tax) => previousValue + tax.value);

      if(totalPayment > balance) {
        onBalanceError?.call();
        return;
      }

      final response = await payBankingTaxesUseCase.executeMultiple(taxIds: pendingTaxesIds);

      final allPaymentsSuccessful = response.every((element) => element.paymentStatus != 'error');

      if(allPaymentsSuccessful) {
        onTapContinue?.call();
      } else {
        onPartialPaymentSuccessful?.call();
      }
      
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ?? 'Erro ao pagar os impostos';
      debugPrint('Error paying taxes: $message');
      onPaymentError?.call();
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    } on Exception catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      onPaymentError?.call();
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }
  
  List<BankingTaxes> _filterTaxesByStatus(List<BankingTaxes> taxes, List<BankingTaxStatus> status) {
    return taxes.where((tax) => status.contains(tax.status)).toList();
  }
}
