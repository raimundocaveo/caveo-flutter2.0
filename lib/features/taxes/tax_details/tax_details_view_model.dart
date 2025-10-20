import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../../../models/tax.dart';
import '../../../shared/utils/clipboard_utils.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../use_cases/get_taxes_by_id_use_case.dart';
import '../use_cases/pay_with_letsbank_use_case.dart';
import '../use_cases/reissue_tax_bill_ticket_use_case.dart';
import '../use_cases/update_taxes_status_use_case.dart';
import 'tax_details_view_controller.dart';

class TaxDetailsViewModel extends TaxDetailsProtocol {
  late Tax _tax;

  bool _isLoading = true;
  bool _isRecalculating = false;
  int _triedToPay = 0;
  int _timerMinutes = 0;

  @override
  final Localization l10n;
  final String? idTax;
  final PayWithLetsbankUseCase payWithLetsbankUseCase;
  final GetTaxesByIdUseCaseProtocol getTaxesByIdUseCase;
  final UpdateTaxesStatusUseCaseProtocol updateTaxesStatusUseCase;
  final ReissueTaxBillTicketUseCaseProtocol reissueTaxBillTicketUseCase;

  TaxDetailsViewModel({
    this.idTax,
    required this.l10n,
    required this.payWithLetsbankUseCase,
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
  String get price => _tax.value.toMoney();

  @override
  String get billCode => _tax.billCode;

  @override
  String get deadline =>
      _tax.deadline.toDate()?.toFormattedString(DateFormatType.shortDisplay) ??
      '';

  @override
  Color get statusColor => _tax.statusColor;

  @override
  Color get statusNameColor => _tax.statusNameColor;

  @override
  String get statusName => _tax.statusName;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isRecalculating => _isRecalculating;

  @override
  bool get hasOmieCash => _tax.enterprise?.hasBank ?? false;

  @override
  bool get isPending => taxStatus(TaxStatus.pending);

  @override
  bool get isExpired => taxStatus(TaxStatus.expired);

  @override
  void didTapPayTax() {
    onTapPayTax?.call();
  }

  @override
  void didTapCopyBillCode() {
    ClipboardUtils.copy(_tax.billCode);
    EventTrigger.triggerEvent(event: Event.copiarCodigo);
    onTapCopyBillCode?.call();
  }

  @override
  void didTapReissueBillTicket() {
    onTapReissueBillTicket?.call();
  }

  @override
  void didTapGenerateBillTicket() {
    EventTrigger.triggerEvent(event: Event.gerouBoleto);
    LaunchUrl.launchInBrowser(_tax.file);
  }

  @override
  bool taxStatus(TaxStatus status) {
    return _tax.status == status;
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
        failure: (error) async {
          await Sentry.captureMessage('Erro ao obter impostos por ID: ${error.description}');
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
      taxesIds: [_tax.id],
      success: () {
        onSuccessUpdateTaxesStatus?.call();
      },
      failure: (error) async{
        await Sentry.captureMessage('Erro ao atualizar status do imposto: ${error.description}');
        onFailureUpdateTaxesStatus?.call(error.description);
      },
    );
  }

  @override
  void didTapConfirmReissueTaxBillTicket() {
    onStartUpdateTaxesStatus?.call();
    reissueTaxBillTicketUseCase.execute(
      taxesIds: [_tax.id],
      success: () {
        onSuccessReissueTaxBillTicket?.call();
      },
      failure: (error) async{
        await Sentry.captureMessage('Erro ao reemitir boleto do imposto: ${error.description}');
        onFailureReissueTaxBillTicket?.call(error.description);
      },
    );
  }

  @override
  void didTapLetsbank() {
    _triedToPay += 1;

    _isReadyForNewRequest().then((isReady) {
      if (isReady) {
        onTapLetsbank?.call(_tax.enterpriseId.toString());
        if (_triedToPay == 1) {
          _payWithLetsbank();
        }
      } else {
        onFailureTimer?.call(l10n
            .alertTimerErrorMessage(Constants.maxMinutesTimer - _timerMinutes));
      }
    });
  }

  void _payWithLetsbank() {
    payWithLetsbankUseCase.execute(
      id: _tax.id.toString(),
      success: (message) {
        onSuccessLetsbank?.call(message);
      },
      failure: (error) async{
        await Sentry.captureMessage('Erro ao pagar com Letsbank: ${error.description}');
        onFailureLetsbank?.call(error.description);
      },
    );
  }

  Future<int> _dateDifference() async {
    final value = await onSavedTime?.call() ?? '';

    final oldDate = DateTime.parse(value);
    final newDate = DateTime.now();

    _timerMinutes = newDate.difference(oldDate).inMinutes;

    return _timerMinutes;
  }

  Future<bool> _isReadyForNewRequest() async {
    final minutes = await _dateDifference();

    return minutes >= Constants.maxMinutesTimer;
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _changeRecalculatingStatus(bool isRecalculating) {
    _isRecalculating = isRecalculating;
    notifyListeners();
  }

  @override
  void recalculateTaxes(int id) {
    _changeRecalculatingStatus(true);

    reissueTaxBillTicketUseCase.execute(
      taxesIds: [id],
      success: () {
        _changeRecalculatingStatus(false);
        _showRecalculatedTaxesAlert();
      },
      failure: (error) {
        onFailureReissueTaxBillTicket?.call(error.description);
        _changeRecalculatingStatus(false);
      },
    );
  }

  void _showRecalculatedTaxesAlert() {
    onShowRecalculatedTaxesAlert?.call();
  }
}
