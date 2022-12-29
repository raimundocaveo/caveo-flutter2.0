import 'package:flutter/material.dart';

import '../../../models/tax.dart';
import '../../../shared/utils/clipboard_utils.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/utils/event_trigger.dart';
import '../use_cases/get_taxes_by_id_use_case.dart';
import '../use_cases/pay_with_letsbank_use_case.dart';
import '../use_cases/reissue_tax_bill_ticket_use_case.dart';
import '../use_cases/update_taxes_status_use_case.dart';
import 'tax_details_view_controller.dart';

class TaxDetailsViewModel extends TaxDetailsProtocol {
  late Tax _tax;
  bool? _isLoading;
  bool? _isLoadingButton;
  int _triedToPay = 0;

  final String? idTax;
  final PayWithLetsbankUseCase payWithLetsbankUseCase;
  final GetTaxesByIdUseCaseProtocol getTaxesByIdUseCase;
  final UpdateTaxesStatusUseCaseProtocol updateTaxesStatusUseCase;
  final ReissueTaxBillTicketUseCaseProtocol reissueTaxBillTicketUseCase;

  TaxDetailsViewModel({
    required this.payWithLetsbankUseCase,
    this.idTax,
    required this.getTaxesByIdUseCase,
    required this.updateTaxesStatusUseCase,
    required this.reissueTaxBillTicketUseCase,
  });

  @override
  Tax get tax => _tax;

  @override
  bool get reissue => _tax.reissue;

  @override
  String get issuer => _tax.issuer;

  @override
  String get price => tax.value.toMoney();

  @override
  String get billCode => tax.billCode;

  @override
  String get deadline => _tax.deadline;

  @override
  Color get statusColor => _tax.statusColor;

  @override
  String get statusName => _tax.statusName;

  @override
  bool get isLoading => _isLoading ?? true;

  @override
  bool get isLoadingButton => _isLoadingButton ?? false;

  @override
  bool get hasOmieCash => _tax.enterprise?.hasBank ?? false;

  @override
  void didTapPayTax() {
    onTapPayTax?.call();
  }

  @override
  void didTapCopyBillCode() {
    ClipboardUtils.copy(tax.billCode);
    EventTrigger.triggerEvent(event: Event.copiar_codigo);
    onTapCopyBillCode?.call();
  }

  @override
  void didTapReissueBillTicket() {
    onTapReissueBillTicket?.call();
  }

  @override
  void didTapGenerateBillTicket() {
    EventTrigger.triggerEvent(event: Event.gerou_boleto);
    LaunchUrl.launchInBrowser(_tax.file);
  }

  @override
  bool taxStatus(TaxStatus status) {
    return _tax.status != status;
  }

  @override
  void getTaxesById() {
    _changeLoadingStatus(true);
    if (idTax != null) {
      getTaxesByIdUseCase.execute(
        id: idTax ?? '',
        success: (tax) {
          _tax = tax;
          _changeLoadingStatus(false);
        },
        failure: (error) {
          onFailureGetTax?.call(error.description);
          _changeLoadingStatus(false);
        },
      );
    }
  }

  @override
  void didTapConfirmPayTax() {
    onStartUpdateTaxesStatus?.call();
    updateTaxesStatusUseCase.execute(
      taxesIds: [tax.id],
      success: () {
        onSuccessUpdateTaxesStatus?.call();
      },
      failure: (error) {
        onFailureUpdateTaxesStatus?.call(error.description);
      },
    );
  }

  @override
  void didTapConfirmReissueTaxBillTicket() {
    onStartUpdateTaxesStatus?.call();
    reissueTaxBillTicketUseCase.execute(
      taxId: tax.id,
      success: () {
        onSuccessReissueTaxBillTicket?.call();
      },
      failure: (error) {
        onFailureReissueTaxBillTicket?.call(error.description);
      },
    );
  }

  @override
  void didTapLetsbank() {
    _setLoadingButton(true);
    _triedToPay += 1;

    Future.delayed(const Duration(seconds: 15), () {
      onTapLetsbank?.call(_tax.enterpriseId.toString());
      _setLoadingButton(false);
    });

    if (_triedToPay == 1) {
      payWithLetsbankUseCase.execute(
        id: _tax.id.toString(),
        success: (message) {
          onSuccessLetsbank?.call(message);
        },
        failure: (error) {
          _setLoadingButton(false);
          onFailureLetsbank?.call(error.description);
        },
      );
    }
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _setLoadingButton(bool isLoading) {
    _isLoadingButton = isLoading;
    notifyListeners();
  }
}
