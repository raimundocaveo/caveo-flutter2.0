import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../shared/utils/loading_notifier.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../models/taxes.dart';
import '../use_cases/get_all_taxes_use_case.dart';
import '../use_cases/get_automatic_payment_status_use_case.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_paid_early_taxes_use_case.dart';
import '../use_cases/get_paid_taxes_montly_use_case.dart';
import '../use_cases/pay_banking_taxes_use_case.dart';
import '../use_cases/reissue_taxes_use_case.dart';
import '../use_cases/set_automatic_payment_status_use_case.dart';
import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  @override
  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  @override
  bool get isPayingTaxes => loadingNotifier.getLoadingState('paying_taxes');

  @override
  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool _isRecalculatingTaxes = false;

  DateTime _month = DateTime.now();

  num _totalTaxesPaid = 0.00;

  num _totalTaxesPending = 0.00;

  num _totalTaxesPaidAndPending = 0.00;

  num _totalBalance = 0.00;

  bool _userHasActiveBankingAccount = false;

  bool _isAutomaticPaymentOn = false;

  bool _shouldRedirectOnToggle = false;

  bool _isPaymentButtonVisible = true;

  @override
  bool get isPaymentButtonVisible => _isPaymentButtonVisible;

  @override
  bool get shouldRedirectOnToggle => _shouldRedirectOnToggle;

  @override
  bool get isAutomaticPaymentOn => _isAutomaticPaymentOn;

  late AutomaticPaymentResponse _settings;

  TaxesListEnum _selectedSegment = TaxesListEnum.emAberto;

  List<BankingTaxes?> _pendingTaxes = [];

  List<BankingTaxes?> _overdueTaxes = [];

  List<BankingTaxes?> _paidTaxes = [];

  Timer? _pollingTimerAccountStatus;
  final int _poolingIntervalForAccountStatus =
      60; // #TODO: Get it from a websocket

  @override
  bool get userHasActiveBankingAccount => _userHasActiveBankingAccount;

  final PayBankingTaxesUseCase payBankingTaxesUseCase;
  final GetAllTaxesUseCase getTaxesUseCase;
  final GetBankAccountUseCase getBankAccountUseCase;
  final ReissueTaxesUseCase reissueTaxesUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;
  final GetPaidYearlyTaxesUseCase getYearlyTaxesUseCase;
  final GetPaidMontlyTaxesUseCase getPaidMontlyTaxesUseCase;
  final GetAutomaticPaymentStatusUseCase getAutomaticPaymentStatusUseCase;
  final SetAutomaticPaymentStatusUseCase setAutomaticPaymentStatusUseCase;

  ListTaxexsViewModel({
    required this.getTaxesUseCase,
    required this.getBankAccountUseCase,
    required this.reissueTaxesUseCase,
    required this.getBankAccountStatusUseCase,
    required this.payBankingTaxesUseCase,
    required this.getYearlyTaxesUseCase,
    required this.getPaidMontlyTaxesUseCase,
    required this.getAutomaticPaymentStatusUseCase,
    required this.setAutomaticPaymentStatusUseCase,
  });

  @override
  bool get isRecalculatingTaxes => _isRecalculatingTaxes;

  @override
  String get monthName => _month.monthName().capitalized();

  @override
  String get totalTaxesPaid => _totalTaxesPaid.toDouble().toMoney();

  @override
  String get totalTaxesPending => _totalTaxesPending.toDouble().toMoney();

  @override
  String get totalTaxesPaidAndPending =>
      _totalTaxesPaidAndPending.toDouble().toMoney();

  @override
  String get totalBalance => _totalBalance.toDouble().toMoney();

  @override
  TaxesListEnum get selectedSegment => _selectedSegment;

  @override
  List<BankingTaxes?> get pendingTaxes => _pendingTaxes;

  @override
  List<BankingTaxes?> get overdueTaxes => _overdueTaxes;

  @override
  List<BankingTaxes?> get paidTaxes => _paidTaxes;

  final String _toggleAutomaticPaymentKey = 'toggle_automatic_payment';

  @override
  bool get isTogglingAutomaticPayment =>
      loadingNotifier.getLoadingState(_toggleAutomaticPaymentKey);

  @override
  Future<bool> toggleAutomaticPayment(bool value) async {
    await Future.delayed(Duration.zero); //verificar
    loadingNotifier.setLoadingState(_toggleAutomaticPaymentKey, true);
    notifyListeners();

    try {
      final response = await setAutomaticPaymentStatusUseCase.execute(value);
      _isAutomaticPaymentOn = response.automaticPayment;
      notifyListeners();
      return true;
    } on Exception catch (e, stackTrace) {
      debugPrint('Erro ao alterar status de pagamento automático: $e');
      debugPrintStack(stackTrace: stackTrace);
      return false;
    } finally {
      loadingNotifier.setLoadingState(_toggleAutomaticPaymentKey, false);
      notifyListeners();
    }
  }

  Future<void> loadAutomaticPaymentSettings() async {
    try {
      _settings = await getAutomaticPaymentStatusUseCase.execute();
      _isAutomaticPaymentOn = _settings.automaticPayment;
      _shouldRedirectOnToggle = _settings.createdAt == _settings.updatedAt;
      notifyListeners();
    } on Exception catch (e, stackTrace) {
      debugPrint('Erro ao carregar status de pagamento automático: $e');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace); 
    }
  }

  void setPaymentButtonVisibility() {
    _isPaymentButtonVisible = userHasActiveBankingAccount &&
        _totalTaxesPaidAndPending.toDouble().toMoney() !=
            0.toDouble().toMoney() &&
        _totalTaxesPaidAndPending.toDouble().toMoney() !=
            _totalTaxesPaid.toDouble().toMoney();
    notifyListeners();
  }

  void setRecalculatingTaxesLoadingState(bool isRecalculatingTaxes) {
    _isRecalculatingTaxes = isRecalculatingTaxes;
    notifyListeners();
  }

  @override
  void setSelectedSegment(TaxesListEnum value) {
    _selectedSegment = value;
    notifyListeners();
  }

  @override
  void onTapSelectMonth() {
    onTapMonthSelector?.call(_month);
  }

  @override
  void updateMonth(DateTime month) {
    _month = month;
    debugPrint('Month selected: $_month');
    notifyListeners();
    getYearlyTaxes();
  }

  @override
  void onPressTax(int taxId) {
    onTapTax?.call(taxId);
  }

  @override
  Future<void> loadData() async {
    loadingNotifier.setLoadingState('page_loader', true);

    final futures = [
      getTaxes(),
      getYearlyTaxes(),
      getAccountBalance(),
      verifyIfUserHasBankingAccount(),
      startPollingForAccountStatus(),
      loadAutomaticPaymentSettings(),
    ];

    try {
      await Future.wait(futures);

      setPaymentButtonVisibility();
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ??
          'Erro ao carregar os dados da conta';
      debugPrint('Error fetching data: $message');
      debugPrintStack(stackTrace: stackTrace);
            await Sentry.captureException(e, stackTrace: stackTrace); 

    } finally {
      loadingNotifier.setLoadingState('page_loader', false);
    }
  }

  Future<void> getTaxes() async {
    try {
      final response = await getTaxesUseCase.execute();

      _pendingTaxes = _filterTaxesByStatus(
          response, [BankingTaxStatus.pending, BankingTaxStatus.expired]);
      _overdueTaxes =
          _filterTaxesByStatus(response, [BankingTaxStatus.expired]);
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ??
          'Erro ao carregar os impostos';
      debugPrint('Error fetching taxes:  $message');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    }

    try {
      final currentlyMonthPaid = await getPaidMontlyTaxesUseCase.execute();

      _totalTaxesPaid = currentlyMonthPaid.fold(
          0, (previousValue, tax) => previousValue + tax.value);

      _totalTaxesPending = _pendingTaxes.fold(
          0, (previousValue, tax) => previousValue + tax!.value);
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ??
          'Erro ao carregar os impostos do mês';
      debugPrint('Error fetching monthly taxes: $message');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace); 
    }

    _totalTaxesPaidAndPending = _totalTaxesPaid + _totalTaxesPending;

    notifyListeners();
  }

  Future<void> getYearlyTaxes() async {
    try {
      debugPrint('Month selected: $_month');
      final response =
          await getYearlyTaxesUseCase.execute(paymentDate: _month.toString());

      _paidTaxes = response;

      notifyListeners();
    } on Error catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ??
          'Erro ao carregar os impostos do ano';
      debugPrint('Error fetching yearly taxes: $message');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }

  Future<void> getAccountBalance() async {
    try {
      final balance = await getBankAccountStatusUseCase.getAccountBalance();
      _totalBalance = balance;
      notifyListeners();
    } on Error catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ??
          'Erro ao carregar o balance da conta';
      debugPrint('Error fetching account balance: $message');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }

  @override
  void alertRecalculateTaxes() {
    onRecalculateTaxes?.call();
  }

  @override
  Future<void> recalculateTaxes() async {
    setRecalculatingTaxesLoadingState(true);

    try {
      await reissueTaxesUseCase.execute();
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ??
          'Erro ao recalcular os impostos';
      debugPrint('Error recalculating tributes: $message');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
      onFailToRecalculate?.call();
    } finally {
      setRecalculatingTaxesLoadingState(false);
    }
  }

  Future<void> verifyIfUserHasBankingAccount() async {
    try {
      final bankAccountStatus =
          await getBankAccountStatusUseCase.getBankAccountStatus();

      if (bankAccountStatus == BankAccountStatusEnum.notFound) {
        return;
      }

      _userHasActiveBankingAccount =
          bankAccountStatus == BankAccountStatusEnum.active;
    } on Error catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ??
          'Erro ao carregar o status da conta';
      debugPrint('Error fetching account status: $message');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }

  List<BankingTaxes> _filterTaxesByStatus(
      List<BankingTaxes> taxes, List<BankingTaxStatus> status) {
    return taxes.where((tax) => status.contains(tax.status)).toList();
  }

  @override
  Future<void> payPendingTaxes() async {
    loadingNotifier.setLoadingState('paying_taxes', true);

    try {
      onTapPayTaxes?.call();
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] as String? ??
          'Erro ao pagar os impostos';
      debugPrint('Error paying taxes: $message');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
      onPaymentError?.call();
    } on Exception catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
      onPaymentError?.call();
    } finally {
      loadingNotifier.setLoadingState('paying_taxes', false);
    }
  }

  Future<void> startPollingForAccountStatus() async {
    _pollingTimerAccountStatus = Timer.periodic(
        Duration(seconds: _poolingIntervalForAccountStatus), (timer) async {
      await verifyIfUserHasBankingAccount();

      notifyListeners();

      if (_userHasActiveBankingAccount) {
        timer.cancel();
      }
    });
  }

  @override
  void cancelPolling() {
    _pollingTimerAccountStatus?.cancel();
  }
}
