import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../api/routes/banking_routes.dart';
import '../../../../api/routes/profile_routes.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../use_cases/get_bank_account_status_use_case.dart';
import '../../use_cases/get_bank_account_use_case.dart';
import '../../use_cases/get_pix_key_use_case.dart';
import '../../use_cases/get_user_profile_use_case.dart';
import 'transfer_request_amount_view_controller.dart';

class TransferRequestAmountViewModel extends TransferRequestAmountProtocol {
  Timer? _bankDetailsPollingTimer;

  final GetBankAccountUseCase getBankDetailsUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;

  TransferRequestAmountViewModel({
    required this.getBankDetailsUseCase,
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
  Future<void> onPressContinue() async {
    final parsedValue = _inputValue
        .replaceAll('.', '')
        .replaceAll(',', '.')
        .replaceAll('R\$', '')
        .trim();

    final parseNum = num.parse(parsedValue);

    if (parseNum > _balance) {
      showBalanceError?.call();
    } else {
      await handleContinueButton(parseNum);
    }

    notifyListeners();
  }

  Future<void> handleContinueButton(num total) async {
    try {
      debugPrint('Continue button pressed');

      final pixKey = await getPixKey();
      final documentNumber = await getDocumentNumber();

      debugPrint('-- Transfer Request Amount --');
      debugPrint('Total: $total');
      debugPrint('Pix key: $pixKey');
      debugPrint('Document number: $documentNumber');

      didTapNext?.call(total, pixKey, documentNumber);
    } on DioException catch (e, stackTrace) {
      debugPrint('Error getting pix key: ${e.response?.data}');

      await Sentry.captureException(e, stackTrace: stackTrace);

      showErrorMessage?.call('Erro ao carregar informações da transferência, tente novamente mais tarde');
    }
  }

  Future<String?> getPixKey() async {
    final response = await GetPixKeyUseCase(routes: BankingRoutes()).execute();

    debugPrint('Pix key: ${response.key}');

    return response.key;
  }

  Future<String> getDocumentNumber() async {
    final profile = await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

    debugPrint('CPF: ${profile.cpf}');

    if(profile.cpf == null) {
      throw Exception('CPF not found');
    }

    return profile.cpf!;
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
