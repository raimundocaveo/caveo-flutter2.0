import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../support/extensions/double_formatter.dart';
import '../../use_cases/get_bank_account_status_use_case.dart';
import '../../use_cases/get_bank_account_use_case.dart';
import 'transfer_request_amount_view_controller.dart';

class TransferRequestAmountViewModel extends TransferRequestAmountProtocol {
  Timer? _bankDetailsPollingTimer;

  late final String pixKey;
  late final String documentNumber;

  final GetBankAccountUseCase getBankDetailsUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;

  TransferRequestAmountViewModel({
    required this.getBankDetailsUseCase,
    required this.pixKey,
    required this.documentNumber,
    required this.getBankAccountStatusUseCase,
  });

  bool _isLoading = false;
  String _inputValue = 'R\$ 0,00';
  bool _isButtonDisabled = true;
  num _balance = 0;

  @override
  final TextEditingController textController = TextEditingController();

  @override
  String get inputValue => _inputValue;

  @override
  bool get isButtonDisabled => _isButtonDisabled;

  @override
  bool get isLoading => _isLoading;

  @override
  String get balance => _balance.toDouble().toMoney();

  @override
  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void updateInputValue(String value) {
    _inputValue = value;

    final parsedValue = num.tryParse(value
            .replaceAll('.', '')
            .replaceAll(',', '.')
            .replaceAll('R\$', '')
            .trim()) ??
        0;

    _isButtonDisabled = parsedValue <= 0;

    notifyListeners();
  }

  @override
  void onPressContinue() {
    final parsedValue = _inputValue
        .replaceAll('.', '')
        .replaceAll(',', '.')
        .replaceAll('R\$', '')
        .trim();

    final parseNum = num.parse(parsedValue);

    if (parseNum > _balance) {
      showBalanceError?.call();
    } else {
      didTapNext?.call(parseNum, pixKey, documentNumber);
    }

    notifyListeners();
  }

  void startBankDetailsPolling() {
    _bankDetailsPollingTimer?.cancel();
    _bankDetailsPollingTimer = Timer.periodic(
      const Duration(seconds: 20),
      (Timer timer) async {
        await fetchBankDetails();
        notifyListeners();
      },
    );
  }

  void stopBankDetailsPolling() {
    _bankDetailsPollingTimer?.cancel();
    _bankDetailsPollingTimer = null;
  }

  @override
  Future<void> loadContent() async {
    startBankDetailsPolling();

    setLoadingState(true);

    await fetchBankDetails();

    setLoadingState(false);
  }

  Future<void> fetchBankDetails() async {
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
}
