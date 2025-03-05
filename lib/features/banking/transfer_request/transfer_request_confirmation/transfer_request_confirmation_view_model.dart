import 'package:dio/dio.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/general_extensions.dart';
import '../../models/transactions_limits.dart';
import '../../use_cases/confirm_2fa_pix_use_case.dart';
import '../../use_cases/create_outgoing_pix_use_case.dart';
import '../../use_cases/get_bank_account_use_case.dart';
import '../../use_cases/get_pix_key_info_use_case.dart';
import '../../use_cases/get_pix_key_use_case.dart';
import '../../use_cases/get_transactions_limits_use_case.dart';
import '../../use_cases/transfer_pix_use_case.dart';
import 'transfer_request_confirmation_view_controller.dart';

class TransferRequestConfirmationViewModel extends TransferRequestConfirmationProtocol {
  @override
  late final num inputValue;

  @override
  late final String pixKey;
  late final String documentNumber;

  String _ownerName = '';
  String _bankName = '';

  bool _isLoading = false;
  bool _isTransferingPix = false;

  final GetPixKeyInfoUseCase getPixKeyInfoUseCase;
  final TransferPixUseCase transferPixUseCase;
  final Confirm2faPixPaymentUseCase confirm2faPixPaymentUseCase;
  final GetBankAccountUseCase getBankAccountUseCase;
  final CreateOutgoingPixUseCase createOutgoingPixUseCase;
  final GetPixKeyUseCase getPixKeyUseCase;
  final GetTransactionsLimitsUseCase getTransactionsLimitsUseCase;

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
  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setTransferingPixState(bool isTransferingPix) {
    _isTransferingPix = isTransferingPix;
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
  }

  Future<void> fetchPixInfo() async {
    try {
      final response = await getPixKeyInfoUseCase.execute(pixKey, documentNumber);

      _bankName = response?.financialInstitution ?? '';
      _ownerName = response?.ownerName ?? '';
    }  on DioException catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }

  Future<void> transferPix() async {
    try {
      const uuid = Uuid();
      final pixKeyInfo = await getPixKeyInfoUseCase.execute(pixKey, documentNumber);
      final bankInfo = await getBankAccountUseCase.execute();

      if(bankInfo == null) {
        throw Exception('Bank account not found');
      }

      final transactionsLimits = await getTransactionsLimits();
      
      final hourNowInBrazil = DateTime.now().toUtc().hour - 3;
      final isNightly = hourNowInBrazil >= 20 || hourNowInBrazil < 6;

      final dailyAmountLimit = isNightly ? transactionsLimits.nightlyAmountLimit : transactionsLimits.dailyAmountLimit;
      final dailyAmountUsed = isNightly ? transactionsLimits.nightlyAmountUsed : transactionsLimits.dailyAmountUsed;
      final limitTitle = isNightly ? 'noturno' : 'diurno';

      if (inputValue.toDouble() > (dailyAmountLimit ?? 0) - (dailyAmountUsed?? 0)) {
        showErrorMessage?.call('Esta transferência excede o limite $limitTitle disponível de ${dailyAmountLimit?.toMoney()}, você ainda pode transferir ${((dailyAmountLimit ?? 0) - (dailyAmountUsed ?? 0)).toMoney()}');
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

      if(response.pixTransferKey == null) {
        throw Exception('Pix transfer key not found');
      }

      if (response.pixTransferStatus == 'pending_2fa_approval') {
        return onTwoFaRequested?.call(pixTransferKey: response.pixTransferKey!, accountKey: bankInfo.accountKey);
      } 

      final totalValue = inputValue.toDouble();
      
      onTransferCompleted?.call(totalValue);

      await createOutgoingPixUseCase.execute(pixKey);
    } on DioException catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }

  @override
  Future<void> confirmTwoFaTransfer(String accountKey, String pixTransferKey, String token) async {
    try {
      await confirm2faPixPaymentUseCase.execute(accountKey, pixTransferKey, token);
      
      try {
        final response = await getPixKeyUseCase.execute();
      
        if(response.isNull() || response.key.isNull()) {
          await createOutgoingPixUseCase.execute(pixKey);
        }
      }  on DioException catch (e, stackTrace) {
        await Sentry.captureException(e, stackTrace: stackTrace);
      }   
    } on Exception catch (e) {
      final error = e as DioException;

      final errorResponse = error.response?.data;
      
      final message = errorResponse != null ? errorResponse['message'] : 'Erro ao confirmar transferência PIX';

      throw Exception(message);
    }
  }

  Future<TransactionsLimits> getTransactionsLimits() async {
    try {
      return await getTransactionsLimitsUseCase.execute();
    } on DioException catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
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
}
