import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../models/tax.dart';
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
  String get dueDate => DateFormat('dd/MM/yyyy').format(_dueDate ?? DateTime.now());

  @override
  String get barcode => _barcode;

  @override
  String get paymentDate => DateFormat('dd/MM/yyyy').format(_paymentDate ?? DateTime.now());

  @override
  bool get isBillcodeVisible => barcode.isNotEmpty && status == TaxStatus.pending;

  @override
  bool get isPaymentDateAvailable => paymentDate.isNotEmpty && status == TaxStatus.paid;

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
    } on Exception catch (error, stackTrace) {
      await Sentry.captureException(error, stackTrace: stackTrace);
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
    } on Exception catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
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
      await Sentry.captureException(e, stackTrace: stackTrace);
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
     debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
      onFailToRecalculate?.call();
    } on Exception catch (e, stackTrace) {
     debugPrintStack(stackTrace: stackTrace);
     await Sentry.captureException(e, stackTrace: stackTrace); 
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

      if(balance != null && balance < _amount) {
        showBalanceError?.call();
        return;
      }

      if(bankAccountInfo == null) {
        throw Exception('Bank account not found');
      }

      final response = await payBankingTaxesUseCase.execute(
        taxId: _taxId.toInteger(),
        paymentAmount: _amount,
        approverDocumentNumber: bankAccountInfo.ownerDocumentNumber
      );
      
      if (response.paymentStatus == 'pending_2fa_approval') {
        final paymentKey = response.paymentKey;

        if (paymentKey == null || paymentKey.isEmpty) {
          throw Exception('Payment key is null');
        }

        onTwoFaRequested?.call(paymentKey: paymentKey, accountId: bankAccountInfo.accountKey, billCode: barcode);
      }

      if(response.paymentStatus == 'executed') {
        onPaymentSuccessful?.call();
        await loadData();
      }
    } on DioException catch (e, stackTrace) {
     debugPrintStack(stackTrace: stackTrace);
      showPaymentError?.call();
    await Sentry.captureException(e, stackTrace: stackTrace); 
    } on Exception catch (e, stackTrace) {
    debugPrintStack(stackTrace: stackTrace);
      showPaymentError?.call();
     await Sentry.captureException(e, stackTrace: stackTrace); 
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
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace); 
      return false;
    } on Exception catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace); 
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
  Future<void> confirm2faCode({ required String code, required String paymentKey, required String accountId, required String billCode }) async {
    try {
      await confirm2faTaxPaymentUseCase.execute(
        code: code,
        paymentKey: paymentKey,
        accountId: accountId,
        billCode: billCode
      );

      await loadData();
    } on Exception catch (e, stackTrace) {
      final error = e as DioException;

      final errorResponse = error.response?.data;

      final message = errorResponse != null ? errorResponse['message'] : 'Erro ao confirmar pagamento';
      await Sentry.captureException(e, stackTrace: stackTrace); 
      throw Exception(message);
    }
  }

  Future<void> verifyIfUserHasBankingAccount() async {
    try {
      final accountStatusResponse = await getBankAccountStatusUseCase.getBankAccountStatus();
      _userHasActiveBankingAccount = accountStatusResponse == BankAccountStatusEnum.active;
    } on DioException catch (e, stackTrace) {
      final responseData = e.response?.data;
      String errorMessage;
      if (responseData is Map<String, dynamic> && responseData.containsKey('message')) {
        errorMessage = responseData['message'];
      } else {
        errorMessage = 'Unknown error occurred';
      }
      debugPrint('Bank account error: $errorMessage');
      await Sentry.captureException(e, stackTrace: stackTrace); 
    }
  }

  Future<void> loadAutomaticPaymentSettings() async {
    try {
      final result = await getAutomaticPaymentStatusUseCase.execute();
      _isAutomaticPaymentOn = result.automaticPayment;
      notifyListeners();
    } on Exception catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
  }
}
