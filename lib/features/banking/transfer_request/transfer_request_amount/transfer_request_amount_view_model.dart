import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../api/routes/banking_routes.dart';
import '../../../../api/routes/profile_routes.dart';
import '../../../../core/domain/entities/logger_metadata.dart';
import '../../../../shared/models/myself_model.dart';
import '../../../../shared/services/logger/logger_service.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../profile/uses_cases/profile_use_case.dart';
import '../../models/transactions_limits.dart';
import '../../use_cases/get_bank_account_status_use_case.dart';
import '../../use_cases/get_bank_account_use_case.dart';
import '../../use_cases/get_monthly_billing_use_case.dart';
import '../../use_cases/get_pix_key_use_case.dart';
import '../../use_cases/get_transactions_limits_use_case.dart';
import '../../use_cases/get_user_profile_use_case.dart';
import '../../use_cases/tax_simulator_use_case.dart';
import '../../use_cases/tax_simulator_without_billing_use_case.dart';
import 'transfer_request_amount_view_controller.dart';

class TransferRequestAmountViewModel extends TransferRequestAmountProtocol {
  Timer? _bankDetailsPollingTimer;

  final GetBankAccountUseCase getBankDetailsUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;
  final GetMonthlyBillingUseCase getMonthlyBillingUseCase;
  final TaxSimulatorUseCase taxSimulatorUseCase;
  final TaxSimulatorWithoutBillingUseCase taxSimulatorWithoutBillingUseCase;
  final ProfileUseCase profileUseCase;

  TransferRequestAmountViewModel({
    required this.getBankDetailsUseCase,
    required this.getBankAccountStatusUseCase,
    required this.getMonthlyBillingUseCase,
    required this.taxSimulatorUseCase,
    required this.profileUseCase,
    required this.taxSimulatorWithoutBillingUseCase,
  });

  bool _isLoading = false;
  bool _isSubmitting = false;
  String _inputValue = 'R\$ 0,00';
  bool _isButtonDisabled = true;
  bool _isNationalSimpleOptant = true;
  Myself? _profile;
  num _balance = 0;
  double? _totalBilling;
  String? _billingError;
  TaxSimulateResponse? _taxSimulationResult;

  @override
  final TextEditingController textController = TextEditingController();

  @override
  String get inputValue => _inputValue;

  @override
  bool get isButtonDisabled => _isButtonDisabled;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isSubmitting => _isSubmitting;

  @override
  String get balance => _balance.toDouble().toMoney();

  double? get totalBilling => _totalBilling;

  String? get billingError => _billingError;

  @override
  TaxSimulateResponse? get taxSimulationResult => _taxSimulationResult;

  @override
  String get availableBalanceAfterTaxes {
    final totalTaxes = _taxSimulationResult?.totalTaxes ?? 0;
    final available = _balance - totalTaxes;
    return available < 0
        ? 0.toDouble().toMoney()
        : available.toDouble().toMoney();
  }

  @override
  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setSubmittingState(bool isSubmitting) {
    _isSubmitting = isSubmitting;
    notifyListeners();
  }

  void setNationalSimpleOptant(bool value) {
    if (_isNationalSimpleOptant != value) {
      _isNationalSimpleOptant = value;
      notifyListeners();
    }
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
    setSubmittingState(true);

    final parsedValue = _inputValue
        .replaceAll('.', '')
        .replaceAll(',', '.')
        .replaceAll('R\$', '')
        .trim();

    final parseNum = num.parse(parsedValue);

    final transactionsLimits = await getTransactionsLimits();

    final hourNowInBrazil = DateTime.now().toUtc().hour - 3;
    final isNightly = hourNowInBrazil >= 20 || hourNowInBrazil < 6;

    final dailyAmountLimit = isNightly
        ? transactionsLimits.nightlyAmountLimit
        : transactionsLimits.dailyAmountLimit;
    final dailyAmountUsed = isNightly
        ? transactionsLimits.nightlyAmountUsed
        : transactionsLimits.dailyAmountUsed;
    final limitTitle = isNightly ? 'noturno' : 'diurno';

    if (parseNum > _balance) {
      showBalanceError?.call();
    } else if (parseNum > (dailyAmountLimit ?? 0) - (dailyAmountUsed ?? 0)) {
      showErrorMessage?.call(
          'Esta transferência excede o limite $limitTitle disponível de ${dailyAmountLimit?.toMoney()}, você ainda pode transferir ${((dailyAmountLimit ?? 0) - (dailyAmountUsed ?? 0)).toMoney()}');
      return;
    } else {
      await handleContinueButton(parseNum);
    }

    setSubmittingState(false);
    notifyListeners();
  }

  Future<void> handleContinueButton(num total) async {
    try {
      final pixKey = await getPixKey();
      final documentNumber = await getDocumentNumber();

      didTapNext?.call(total, pixKey, documentNumber);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar informações da transferência',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestAmountViewModel',
          additionalData: {'action': 'get_pix_key'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar informações da transferência',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      showErrorMessage?.call(
          'Erro ao carregar informações da transferência, tente novamente mais tarde');
    }
  }

  Future<String?> getPixKey() async {
    final response = await GetPixKeyUseCase(routes: BankingRoutes()).execute();
    return response.key;
  }

  Future<String> getDocumentNumber() async {
    final profile =
        await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

    if (profile.cpf == null) {
      throw Exception('CPF not found');
    }

    return profile.cpf!;
  }

  Future<void> getProfile() async {
    final profile =
        await GetUserProfileUseCase(routes: ProfileRoutes()).execute();
    _profile = profile;

    setNationalSimpleOptant(
      profile.enterprises?.first.isNationalSimpleOptant ?? true,
    );
  }

  Future<String> getEnterpriseDocumentNumber() async {
    final profile =
        await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

    if (profile.enterprises?.first.documentNumber == null) {
      throw Exception('Enterprise not found');
    }

    return profile.enterprises?.first.documentNumber ?? '';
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

    final futures = [
      getProfile(),
      fetchBankDetails(),
      fetchBillingAndSimulateTaxes(),
    ];

    await Future.wait(futures);

    setLoadingState(false);
  }

  Future<void> fetchBankDetails() async {
    try {
      final balance = await getBankAccountStatusUseCase.getAccountBalance();
      _balance = balance;
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar saldo da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestAmountViewModel',
          additionalData: {'action': 'fetch_bank_details'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on DioException catch (e, stackTrace) {
      final errorMessage = e.response?.data['message'];

      LoggerService.error(
        'Erro ao carregar saldo da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestAmountViewModel',
          additionalData: {'action': 'fetch_bank_details'},
          response: {
            'error_message':
                errorMessage ?? 'Erro ao carregar saldo da conta bancária',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  Future<TransactionsLimits> getTransactionsLimits() async {
    try {
      return await GetTransactionsLimitsUseCase(routes: BankingRoutes())
          .execute();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar limites de transações',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestAmountViewModel',
          additionalData: {'action': 'get_transactions_limits'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar limites de transações',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return TransactionsLimits(
        dailyAmountLimit: 0,
        dailyAmountPercentage: 0,
        dailyAmountUsed: 0,
        selfDailyAmountLimit: 0,
        selfDailyAmountPercentage: 0,
        selfDailyAmountUsed: 0,
        nightlyAmountLimit: 0,
        nightlyAmountPercentage: 0,
        nightlyAmountUsed: 0,
        selfNightlyAmountLimit: 0,
        selfNightlyAmountPercentage: 0,
        selfNightlyAmountUsed: 0,
      );
    }
  }

  Future<void> fetchBillingAndSimulateTaxes() async {
    setLoadingState(true);
    _billingError = null;
    notifyListeners();

    final profile =
        await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

    final enterpriseId = profile.enterprises?[0].id;

    if (enterpriseId == null) {
      _billingError = 'ID da empresa não encontrado';
      notifyListeners();
      return;
    }

    try {
      final enterpriseDocumentNumber = await getEnterpriseDocumentNumber();

      _taxSimulationResult = await taxSimulatorUseCase.execute(
          value: 0, documentNumber: enterpriseDocumentNumber);

      notifyListeners();
    } on DioException catch (e, stackTrace) {
      _billingError = 'Erro ao buscar faturamento ou simular impostos';
      LoggerService.error(
        'Erro ao buscar faturamento ou simular impostos',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestAmountViewModel',
          additionalData: {'action': 'fetch_billing_and_simulate_taxes'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao buscar faturamento ou simular impostos',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      showErrorMessage?.call(_billingError ?? 'Erro desconhecido');
    } on Exception catch (e, stackTrace) {
      _billingError = 'Erro ao buscar faturamento ou simular impostos';
      LoggerService.error(
        'Erro ao buscar faturamento ou simular impostos',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestAmountViewModel',
          additionalData: {'action': 'fetch_billing_and_simulate_taxes'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      showErrorMessage?.call(_billingError ?? 'Erro desconhecido');
    } finally {
      setLoadingState(false);
    }
  }

  @override
  bool get isNationalSimpleOptant => _isNationalSimpleOptant;
}
