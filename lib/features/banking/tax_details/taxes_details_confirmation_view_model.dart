import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../core/domain/entities/logger_metadata.dart';
import '../../../models/tax.dart';
import '../../../shared/services/logger/logger.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/utils/event_trigger.dart';
import '../use_cases/confirm_2fa_taxes_use_case.dart';
import '../use_cases/get_automatic_payment_status_use_case.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_banking_tax_by_id.dart';
import '../use_cases/pay_banking_taxes_use_case.dart';
import '../use_cases/reissue_taxes_use_case.dart';
import '../use_cases/update_tax_status_use_case.dart';
import 'taxes_details_confirmation_view_controller.dart';

class TaxDetailViewModel extends TaxDetailProtocol {
  late final String _taxId;

  bool _isLoading = false;

  bool _isRecalculatingTaxes = false;

  bool _isPayingTax = false;

  num _amount = 0.00;

  String _issuer = '';

  DateTime? _dueDate = DateTime.now();

  late String _file;

  String _barcode = '';

  DateTime? _paymentDate = DateTime.now();

  TaxStatus _status = TaxStatus.waiting;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isRecalculatingTaxes => _isRecalculatingTaxes;

  @override
  bool get isPayingTax => _isPayingTax;

  @override
  String get amount => _amount.toDouble().toMoney();

  @override
  String get issuer => _issuer;

  @override
  String get dueDate =>
      DateFormat('dd/MM/yyyy').format(_dueDate ?? DateTime.now());

  @override
  String get barcode => _barcode;

  @override
  String get paymentDate =>
      DateFormat('dd/MM/yyyy').format(_paymentDate ?? DateTime.now());

  @override
  bool get isBillcodeVisible =>
      barcode.isNotEmpty && status == TaxStatus.pending;

  @override
  bool get isPaymentDateAvailable =>
      paymentDate.isNotEmpty && status == TaxStatus.paid;

  @override
  TaxStatus get status => _status;

  bool _userHasActiveBankingAccount = false;

  @override
  bool get userHasActiveBankingAccount => _userHasActiveBankingAccount;

  bool _isUpdatingTaxStatus = false;

  @override
  bool get isUpdatingTaxStatus => _isUpdatingTaxStatus;

  bool _isUpdateVisible = false;

  @override
  bool get isUpdateVisible => _isUpdateVisible;

  bool _isAutomaticPaymentOn = false;

  @override
  bool get isAutomaticPaymentOn => _isAutomaticPaymentOn;

  final GetTaxesByIdUseCase getTaxesByIdUseCase;
  final ReissueTaxesUseCase reissueTaxesUseCase;
  final PayBankingTaxesUseCase payBankingTaxesUseCase;
  final UpdateTaxStatusUseCase updateTaxStatusUseCase;
  final GetBankAccountUseCase getBankAccountUseCase;
  final Confirm2faTaxPaymentUseCase confirm2faTaxPaymentUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;
  final GetAutomaticPaymentStatusUseCase getAutomaticPaymentStatusUseCase;

  TaxDetailViewModel({
    required String taxId,
    required this.getTaxesByIdUseCase,
    required this.reissueTaxesUseCase,
    required this.payBankingTaxesUseCase,
    required this.updateTaxStatusUseCase,
    required this.getBankAccountUseCase,
    required this.confirm2faTaxPaymentUseCase,
    required this.getBankAccountStatusUseCase,
    required this.getAutomaticPaymentStatusUseCase,
  }) {
    _taxId = taxId;
  }

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setRecalculatingTaxesLoadingState(bool isRecalculatingTaxes) {
    _isRecalculatingTaxes = isRecalculatingTaxes;
    notifyListeners();
  }

  void setPayingTaxLoadingState(bool isPayingTax) {
    _isPayingTax = isPayingTax;
    notifyListeners();
  }

  @override
  Future<void> didTapGenerateBill() async {
    try {
      await EventTrigger.triggerEvent(event: Event.gerouBoleto);
      await LaunchUrl.launchInBrowser(_file);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar o arquivo do boleto',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'load_bill_file'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar o arquivo do boleto',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      onFailToLoadBillFile?.call();
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar o arquivo do boleto',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'load_bill_file'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      onFailToLoadBillFile?.call();
    }
  }

  @override
  Future<void> loadData() async {
    setLoadingState(true);

    try {
      await verifyIfUserHasBankingAccount();
      await loadAutomaticPaymentSettings();
      await getTaxDetails();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar os dados do imposto',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'load_data'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      onFailToLoadData?.call();
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar os dados do imposto',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'load_data'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      onFailToLoadData?.call();
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> getTaxDetails() async {
    final response = await getTaxesByIdUseCase.execute(_taxId);

    _amount = response.value;
    _issuer = response.issuer;
    _dueDate = response.paymentDeadline;
    _barcode = response.billCode;
    _paymentDate = response.paymentDate;
    _status = response.status;
    _file = response.file;
    _isUpdateVisible = !isPaymentDateAvailable;
  }

  @override
  Future<void> copyBarcodeToClipboard() async {
    try {
      await Clipboard.setData(ClipboardData(text: barcode));
      onTapCopyToClipboard?.call();
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao copiar o código de barras',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'copy_barcode_to_clipboard'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      onFailToTapCopyToClipboard?.call();
    }
  }

  @override
  Future<void> alertRecalculate() async {
    onRecalculateAlert?.call();
  }

  @override
  Future<void> recalculateTax() async {
    setRecalculatingTaxesLoadingState(true);

    try {
      await reissueTaxesUseCase.execute(taxesIds: [_taxId.toInteger()]);
      await loadData();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao recalcular impostos',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'recalculate_taxes'},
          response: {
            'error_message':
                e.response?.data?['message'] ?? 'Erro ao recalcular impostos',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      onFailToRecalculate?.call();
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao recalcular impostos',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'recalculate_taxes'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      onFailToRecalculate?.call();
    } finally {
      setRecalculatingTaxesLoadingState(false);
    }
  }

  @override
  Future<void> payTax() async {
    setPayingTaxLoadingState(true);

    try {
      final bankAccountInfo = await getBankAccountUseCase.execute();

      final balance = bankAccountInfo?.balance;

      if (balance != null && balance < _amount) {
        showBalanceError?.call();
        return;
      }

      if (bankAccountInfo == null) {
        throw Exception('Bank account not found');
      }

      final response = await payBankingTaxesUseCase.execute(
          taxId: _taxId.toInteger(),
          paymentAmount: _amount,
          approverDocumentNumber: bankAccountInfo.ownerDocumentNumber);

      if (response.paymentStatus == 'pending_2fa_approval') {
        final paymentKey = response.paymentKey;

        if (paymentKey == null || paymentKey.isEmpty) {
          throw Exception('Payment key is null');
        }

        onTwoFaRequested?.call(
            paymentKey: paymentKey,
            accountId: bankAccountInfo.accountKey,
            billCode: barcode);
      }

      if (response.paymentStatus == 'executed') {
        onPaymentSuccessful?.call();
        await loadData();
      }
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao pagar imposto',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'pay_tax'},
          response: {
            'error_message':
                e.response?.data?['message'] ?? 'Erro ao pagar imposto',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      showPaymentError?.call();
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao pagar imposto',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'pay_tax'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      showPaymentError?.call();
    } finally {
      setPayingTaxLoadingState(false);
    }
  }

  void setUpdatingTaxStatusLoadingState(bool isUpdating) {
    _isUpdatingTaxStatus = isUpdating;
    notifyListeners();
  }

  @override
  Future<bool> updateTaxStatus() async {
    setUpdatingTaxStatusLoadingState(true);

    try {
      await updateTaxStatusUseCase.execute(
        taxId: double.parse(_taxId),
      );
      _status = TaxStatus.paid;
      _paymentDate = DateTime.now();
      notifyListeners();

      return true;
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao atualizar status do imposto',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'update_tax_status'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao atualizar status do imposto',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return false;
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao atualizar status do imposto',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'update_tax_status'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return false;
    } finally {
      setUpdatingTaxStatusLoadingState(false);
    }
  }

  @override
  Future<void> resendCode() async {
    await Future.delayed(const Duration(seconds: 3));
  }

  @override
  Future<void> confirm2faCode(
      {required String code,
      required String paymentKey,
      required String accountId,
      required String billCode}) async {
    try {
      await confirm2faTaxPaymentUseCase.execute(
        code: code,
        paymentKey: paymentKey,
        accountId: accountId,
        billCode: billCode,
      );

      await loadData();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao confirmar pagamento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'confirm_2fa_code'},
          response: {
            'error_message':
                e.response?.data?['message'] ?? 'Erro ao confirmar pagamento',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      rethrow;
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao confirmar pagamento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'confirm_2fa_code'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      rethrow;
    }
  }

  Future<void> verifyIfUserHasBankingAccount() async {
    try {
      final accountStatusResponse =
          await getBankAccountStatusUseCase.getBankAccountStatus();
      _userHasActiveBankingAccount =
          accountStatusResponse == BankAccountStatusEnum.active;
    } on DioException catch (e) {
      final responseData = e.response?.data;

      String? errorMessage;

      if (responseData is Map<String, dynamic> &&
          responseData.containsKey('message')) {
        errorMessage = responseData['message'];
      } else {
        errorMessage = 'Unknown error occurred';
      }

      LoggerService.error(
        'Erro ao verificar se o usuário tem conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'verify_user_has_banking_account'},
          response: {
            'error_message': errorMessage ??
                'Erro ao verificar se o usuário tem conta bancária',
            'status_code': e.response?.statusCode,
            'stack_trace': e.stackTrace.toString(),
          },
        ),
      );
    }
  }

  Future<void> loadAutomaticPaymentSettings() async {
    try {
      final result = await getAutomaticPaymentStatusUseCase.execute();
      _isAutomaticPaymentOn = result.automaticPayment;
      notifyListeners();
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar configurações de pagamento automático',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TaxDetailViewModel',
          additionalData: {'action': 'load_automatic_payment_settings'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }
}
