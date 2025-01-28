import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../models/taxes.dart';
import '../use_cases/get_all_taxes_use_case.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/reissue_taxes_use_case.dart';
import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  bool _isLoading = false;

  bool _isRecalculatingTaxes = false;

  DateTime _month = DateTime.now();

  num _totalTaxesPaid = 0.00;

  num _totalTaxesPending = 0.00;

  num _totalTaxesPaidAndPending = 0.00;

  num _totalBalance = 0.00;

  TaxesListEnum _selectedSegment = TaxesListEnum.mesAtual;

  List<BankingTaxes?> _pendingTaxes = [];

  List<BankingTaxes?> _overdueTaxes = [];

  List<BankingTaxes?> _paidTaxes = [];

  final GetAllTaxesUseCase getTaxesUseCase;
  final GetBankAccountUseCase getBankAccountUseCase;
  final ReissueTaxesUseCase reissueTaxesUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;

  ListTaxexsViewModel({
    required this.getTaxesUseCase,
    required this.getBankAccountUseCase,
    required this.reissueTaxesUseCase,
    required this.getBankAccountStatusUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isRecalculatingTaxes => _isRecalculatingTaxes;

  @override
  String get monthName => _month.monthName().capitalized();

  @override
  String get totalTaxesPaid => _totalTaxesPaid.toDouble().toMoney();

  @override
  String get totalTaxesPending => _totalTaxesPending.toDouble().toMoney();

  @override
  String get totalTaxesPaidAndPending => _totalTaxesPaidAndPending.toDouble().toMoney();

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

  @override
  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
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
    notifyListeners();
  }

  @override
  void onPressTax(int taxId) {
    onTapTax?.call(taxId);
  }

  @override
  Future<void> loadData() async {
    setLoadingState(true);
    
    try {
      await getTaxes();

      final accountStatusResponse = await getBankAccountStatusUseCase.execute();

      if(accountStatusResponse.status != BankAccountStatusEnum.active) {
        return;
      }

      final bankInfo = await getBankAccountUseCase.execute();

      _totalBalance = bankInfo?.balance ?? 0;
    } on DioException catch (e) {
      debugPrint(e.message);      
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> getTaxes() async {
    final response = await getTaxesUseCase.execute();

    _pendingTaxes = _filterTaxesByStatus(response, [BankingTaxStatus.pending, BankingTaxStatus.waiting]);
    _overdueTaxes = _filterTaxesByStatus(response, [BankingTaxStatus.expired]);
    _paidTaxes = _filterTaxesByStatus(response, [BankingTaxStatus.paid]);

    _totalTaxesPaid = _paidTaxes.fold(0, (previousValue, tax) => previousValue + tax!.value);
    _totalTaxesPending = _pendingTaxes.fold(0, (previousValue, tax) => previousValue + tax!.value);
    _totalTaxesPaidAndPending = _totalTaxesPaid + _totalTaxesPending;

    notifyListeners();
  }

  @override
  Future<void> recalculateTaxes() async {
    setRecalculatingTaxesLoadingState(true);

    try {
      await reissueTaxesUseCase.execute();
    } on DioException catch (e) {
      debugPrint(e.message);
    } finally {
      setRecalculatingTaxesLoadingState(false);
    }
  }

  List<BankingTaxes> _filterTaxesByStatus(List<BankingTaxes> taxes, List<BankingTaxStatus> status) {
    return taxes.where((tax) => status.contains(tax.status)).toList();
  }
}
