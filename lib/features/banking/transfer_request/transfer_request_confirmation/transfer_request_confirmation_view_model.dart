import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../../../../api/routes/profile_routes.dart';
import '../../../../core/domain/entities/logger_metadata.dart';
import '../../../../shared/services/logger/logger_service.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/general_extensions.dart';
import '../../../profile/uses_cases/profile_use_case.dart';
import '../../models/transactions_limits.dart';
import '../../use_cases/confirm_2fa_pix_use_case.dart';
import '../../use_cases/create_outgoing_pix_use_case.dart';
import '../../use_cases/get_bank_account_status_use_case.dart';
import '../../use_cases/get_bank_account_use_case.dart';
import '../../use_cases/get_monthly_billing_use_case.dart';
import '../../use_cases/get_pix_key_info_use_case.dart';
import '../../use_cases/get_pix_key_use_case.dart';
import '../../use_cases/get_transactions_limits_use_case.dart';
import '../../use_cases/get_user_profile_use_case.dart';
import '../../use_cases/tax_simulator_without_billing_use_case.dart';
import '../../use_cases/transfer_pix_use_case.dart';
import 'transfer_request_confirmation_view_controller.dart';

class TransferRequestConfirmationViewModel
    extends TransferRequestConfirmationProtocol {
  @override
  late final num inputValue;

  @override
  late final String pixKey;
  late final String documentNumber;

  String _ownerName = '';
  String _bankName = '';

  bool _isLoading = false;
  bool _isTransferingPix = false;
  bool _shouldShowWarning = false;

  final GetPixKeyInfoUseCase getPixKeyInfoUseCase;
  final TransferPixUseCase transferPixUseCase;
  final Confirm2faPixPaymentUseCase confirm2faPixPaymentUseCase;
  final GetBankAccountUseCase getBankAccountUseCase;
  final CreateOutgoingPixUseCase createOutgoingPixUseCase;
  final GetPixKeyUseCase getPixKeyUseCase;
  final GetTransactionsLimitsUseCase getTransactionsLimitsUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;
  final GetMonthlyBillingUseCase getMonthlyBillingUseCase;
  final TaxSimulatorUseCase taxSimulatorUseCase;
  final ProfileUseCase profileUseCase;

  TransferRequestConfirmationViewModel({
    required this.inputValue,
    required this.getPixKeyInfoUseCase,
    required this.transferPixUseCase,
    required this.pixKey,
    required this.documentNumber,
    required this.confirm2faPixPaymentUseCase,
    required this.getBankAccountUseCase,
    required this.createOutgoingPixUseCase,
    required this.getPixKeyUseCase,
    required this.getTransactionsLimitsUseCase,
    required this.getBankAccountStatusUseCase,
    required this.getMonthlyBillingUseCase,
    required this.taxSimulatorUseCase,
    required this.profileUseCase,
  });

  @override
  String get inputValueFormatted => inputValue.toDouble().toMoney();

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isTransferingPix => _isTransferingPix;

  @override
  String get ownerName => _ownerName;

  @override
  String get bankName => _bankName;

  @override
  bool get shouldShowWarning => _shouldShowWarning;

  @override
  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setTransferingPixState(bool isTransferingPix) {
    _isTransferingPix = isTransferingPix;
    notifyListeners();
  }

  void setShouldShowWarning(bool value) {
    _shouldShowWarning = value;
    notifyListeners();
  }

  @override
  Future<void> onTapNext() async {
    setTransferingPixState(true);
    await transferPix();
    setTransferingPixState(false);
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);
    await fetchPixInfo();
    setLoadingState(false);
    await fetchMaxTransfer();
  }

  Future<void> fetchPixInfo() async {
    try {
      final response =
          await getPixKeyInfoUseCase.execute(pixKey, documentNumber);

      _bankName = response?.financialInstitution ?? '';
      _ownerName = response?.ownerName ?? '';
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar informações da transferência',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'fetch_pix_info'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar informações da transferência',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar informações da transferência',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'fetch_pix_info'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  Future<void> transferPix() async {
    try {
      const uuid = Uuid();
      final pixKeyInfo =
          await getPixKeyInfoUseCase.execute(pixKey, documentNumber);
      final bankInfo = await getBankAccountUseCase.execute();

      if (bankInfo == null) {
        throw Exception('Bank account not found');
      }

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

      if (inputValue.toDouble() >
          (dailyAmountLimit ?? 0) - (dailyAmountUsed ?? 0)) {
        showErrorMessage?.call(
            'Esta transferência excede o limite $limitTitle disponível de ${dailyAmountLimit?.toMoney()}, você ainda pode transferir ${((dailyAmountLimit ?? 0) - (dailyAmountUsed ?? 0)).toMoney()}');
        return;
      }

      final response = await transferPixUseCase.execute(
        uuid.v4(),
        'key',
        pixKey,
        inputValue,
        pixKeyInfo!.endToEndId!,
        'Transferência PIX',
        {
          'approver_document_number': documentNumber,
          'contact_type': 'email',
        },
      );

      if (response.pixTransferKey == null) {
        throw Exception('Pix transfer key not found');
      }

      if (response.pixTransferStatus == 'pending_2fa_approval') {
        return onTwoFaRequested?.call(
            pixTransferKey: response.pixTransferKey!,
            accountKey: bankInfo.accountKey);
      }

      final totalValue = inputValue.toDouble();

      onTransferCompleted?.call(totalValue);

      await createOutgoingPixUseCase.execute(pixKey);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao realizar transferência PIX',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'transfer_pix'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao realizar transferência PIX',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      showErrorMessage?.call('Erro ao realizar transferência PIX');
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao realizar transferência PIX',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'transfer_pix'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      showErrorMessage?.call('Erro ao realizar transferência PIX');
    }
  }

  @override
  Future<void> confirmTwoFaTransfer(
      String accountKey, String pixTransferKey, String token) async {
    try {
      await confirm2faPixPaymentUseCase.execute(
          accountKey, pixTransferKey, token);

      try {
        final response = await getPixKeyUseCase.execute();

        if (response.isNull() || response.key.isNull()) {
          await createOutgoingPixUseCase.execute(pixKey);
        }
      } on DioException catch (e, stackTrace) {
        LoggerService.error(
          'Erro ao confirmar transferência PIX',
          error: e,
          metadata: LoggerMetadata(
            resource: 'TransferRequestConfirmationViewModel',
            additionalData: {'action': 'confirm_2fa_transfer'},
            response: {
              'error_message': e.response?.data?['message'] ??
                  'Erro ao confirmar transferência PIX',
              'status_code': e.response?.statusCode,
              'stack_trace': stackTrace.toString(),
            },
          ),
        );
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao confirmar transferência PIX',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'confirm_2fa_transfer'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      throw Exception('Erro ao confirmar transferência PIX');
    }
  }

  Future<TransactionsLimits> getTransactionsLimits() async {
    try {
      return await getTransactionsLimitsUseCase.execute();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar limites de transações',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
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

  Future<String> getEnterpriseDocumentNumber() async {
    final profile =
        await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

    if (profile.enterprises?.first.documentNumber == null) {
      throw Exception('Enterprise not found');
    }

    return profile.enterprises?.first.documentNumber ?? '';
  }

  Future<void> fetchMaxTransfer() async {
    num balance = 0;
    final now = DateTime.now();
    final formattedDate = now.yyyyMMdd();
    double totalBilling = 0;
    dynamic taxes;
    final profile =
        await GetUserProfileUseCase(routes: ProfileRoutes()).execute();
    final enterpriseId = profile.enterprises?[0].id;

    if (enterpriseId == null) {
      return;
    }

    try {
      balance = await getBankAccountStatusUseCase.getAccountBalance();
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar saldo da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'get_bank_account_status'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar saldo da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'get_bank_account_status'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao buscar saldo da conta bancária',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }

    try {
      totalBilling = await getMonthlyBillingUseCase.execute(
          enterpriseId: enterpriseId, date: formattedDate);
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar faturamento mensal',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'get_monthly_billing'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar faturamento mensal',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'get_monthly_billing'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao buscar faturamento mensal',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }

    try {
      final enterpriseDocumentNumber = await getEnterpriseDocumentNumber();
      taxes = await taxSimulatorUseCase.execute(
          value: totalBilling, documentNumber: enterpriseDocumentNumber);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar impostos',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'get_taxes'},
          response: {
            'error_message':
                e.response?.data?['message'] ?? 'Erro ao buscar impostos',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar impostos',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestConfirmationViewModel',
          additionalData: {'action': 'get_taxes'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }

    final transfMax =
        double.parse((balance - (taxes?.totalTaxes ?? 0)).toStringAsFixed(2));

    setShouldShowWarning(inputValue > transfMax);
  }
}
