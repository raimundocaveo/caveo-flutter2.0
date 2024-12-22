import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

import '../../../models/tax.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/styles/app_colors.dart';
import '../models/bank_info.dart';
import '../use_cases/confirm_2fa_taxes_use_case.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_banking_tax_by_id.dart';
import '../use_cases/pay_banking_taxes_use_case.dart';
import 'taxes_details_confirmation_view_controller.dart';

class TaxDetailViewModel extends TaxDetailProtocol {
  late final String _taxId;

  GetTaxesByIdUseCase getTaxesByIdUseCase;
  PayBankingTaxesUseCase payBankingTaxesUseCase;
  Confirm2faTaxPaymentUseCase confirm2faTaxPaymentUseCase;
  GetBankAccountUseCase getBankAccountUseCase;

  bool _isLoading = false;
  bool _isConfirmingPayment = false;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isConfirmingPayment => _isConfirmingPayment;

  @override
  String amount = 'R\$ 00,00';

  @override
  String issuer = '';

  @override
  String dueDate = '';

  @override
  String barcode = '';

  @override
  String paymentDate = '';

  @override
  TaxStatus status = TaxStatus.waiting;

  TaxDetailViewModel(
      this._taxId,
      this.getTaxesByIdUseCase,
      this.payBankingTaxesUseCase,
      this.confirm2faTaxPaymentUseCase,
      this.getBankAccountUseCase);

  @override
  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setConfirmingPaymentState(bool isConfirmingPayment) {
    _isConfirmingPayment = isConfirmingPayment;
    notifyListeners();
  }

  @override
  void onTapNext() {}

  @override
  void copyBarcodeToClipboard() {}

  @override
  Future<void> loadContent() async {
    await getTaxesById(_taxId);
  }

  @override
  bool shouldDisplayAction() {
    return status == TaxStatus.expired || status == TaxStatus.pending;
  }

  @override
  bool shouldDisplayBarcode() {
    return status == TaxStatus.pending;
  }

  @override
  Future<void> actionByStatus() async {
    setConfirmingPaymentState(true);

    switch (status) {
      case TaxStatus.expired:
        debugPrint('Expired');
        break;
      case TaxStatus.pending:
        await payTaxes(int.parse(_taxId));
        break;
      default:
        break;
    }

    setConfirmingPaymentState(false);
  }

  @override
  String actionTextByStatus() {
    var actionButtonText = '';

    switch (status) {
      case TaxStatus.expired:
        actionButtonText = 'Recalcular Imposto';
        break;
      case TaxStatus.pending:
        actionButtonText = 'Pagar com Saldo da Conta';
        break;
      default:
        break;
    }

    return actionButtonText;
  }

  @override
  String badgeStatus() {
    var badgeText = '';

    switch (status) {
      case TaxStatus.expired:
        badgeText = 'Vencido';
        break;
      case TaxStatus.pending:
        badgeText = 'Pendente';
        break;
      case TaxStatus.paid:
        badgeText = 'Pago';
        break;
      default:
        break;
    }

    return badgeText;
  }

  @override
  Color badgeColor() {
    var badgeColor = AppColors.baseGrayWithOpactity;

    switch (status) {
      case TaxStatus.expired:
        badgeColor = AppColors.red.withAlpha(30);
        break;
      case TaxStatus.pending:
        badgeColor = AppColors.orange.withAlpha(5);
        break;
      case TaxStatus.paid:
        badgeColor = AppColors.green.withAlpha(30);
        break;
      default:
        break;
    }

    return badgeColor;
  }

  @override
  Color badgeTextColor() {
    var badgeTextColor = AppColors.baseGrayWithOpactity;

    switch (status) {
      case TaxStatus.expired:
        badgeTextColor = AppColors.red;
        break;
      case TaxStatus.pending:
        badgeTextColor = AppColors.orange;
        break;
      case TaxStatus.paid:
        badgeTextColor = AppColors.green;
        break;
      default:
        break;
    }

    return badgeTextColor;
  }

  Future<void> payTaxes(int taxId) async {
    try {
      final bankInfo = await getBankAccount();

      if (bankInfo == null) {
        throw Exception('Bank info is null');
      }

      final response = await payBankingTaxesUseCase.execute(
          taxId, bankInfo.ownerDocumentNumber);

      if (response.paymentStatus == 'pending_2fa_approval') {
        final paymentKey = response.paymentKey;

        if (paymentKey == null || paymentKey.isEmpty) {
          throw Exception('Payment key is null');
        }

        onTwoFaRequested?.call(
            paymentKey, 'a5c47c3c-7371-4ec7-9b64-bb5d11866cfa');
      } else {
        onTapContinue?.call();
      }
    } on DioException catch (e) {
      debugPrint(
          'Error Paying Taxes: ${e.response}'); // #TODO: Handle error for paying taxes
    }
  }

  @override
  Future<void> confirmTwoFaTaxes(
      String code, String paymentKey, String accountId) async {
    await confirm2faTaxPaymentUseCase.execute(code, paymentKey, accountId);
  }

  Future<void> getTaxesById(String id) async {
    final tax = await getTaxesByIdUseCase.execute(id);

    amount = tax.value.toMoney();
    issuer = tax.issuer;
    dueDate = tax.deadline;
    barcode = tax.billCode;
    status = tax.status;
    paymentDate = tax.paymentDate.toString();
  }

  Future<BankInfo?> getBankAccount() async {
    return await getBankAccountUseCase.execute();
  }
}
