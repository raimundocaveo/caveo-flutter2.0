import 'package:flutter/widgets.dart';

import '../../../models/tax.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/styles/app_colors.dart';
import '../../taxes/use_cases/get_taxes_by_id_use_case.dart';
import 'taxes_details_confirmation_view_controller.dart';

class TaxDetailViewModel extends TaxDetailProtocol {
  late final String _taxId;

  GetTaxesByIdUseCase getTaxesByIdUseCase;

  bool _isLoading = false;

  @override
  bool get isLoading => _isLoading;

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

  TaxDetailViewModel(this._taxId, this.getTaxesByIdUseCase);

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
  }

  @override
  void onTapNext() {}

  @override
  void copyBarcodeToClipboard() {}

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    getTaxesByIdUseCase.execute(
      id: _taxId,
      success: (tax) => {
        amount = tax.value.toMoney(),
        issuer = tax.issuer,
        dueDate = tax.deadline,
        barcode = tax.billCode,
        status = tax.status,
        paymentDate = tax.paymentDate.toString(),
      },
      failure: (error) => {
        debugPrint('Error: $error'),
      },
      onComplete: () {
        setLoadingState(false);
      },
    );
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
  void actionByStatus() {
    switch (status) {
      case TaxStatus.expired:
        debugPrint('Expired');
        break;
      case TaxStatus.pending:
        debugPrint('Pending');
        break;
      default:
        break;
    }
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
}
