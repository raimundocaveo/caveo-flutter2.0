import '../../../models/tax.dart';
import '../../../shared/utils/clipboard_utils.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/utils/event_trigger.dart';
import '../use_cases/get_taxes_by_id_use_case.dart';
import '../use_cases/pay_with_letsbank_use_case.dart';
import '../use_cases/reissue_tax_bill_ticket_use_case.dart';
import '../use_cases/update_taxes_status_use_case.dart';
import 'tax_details_view_controller.dart';

class TaxDetailsViewModel extends TaxDetailsProtocol {
  late Tax _tax;
  late bool? _isLoading;
  bool? _isLoadingButton;

  final String idTax;
  final PayWithLetsbankUseCase payWithLetsbankUseCase;

  final GetTaxesByIdUseCaseProtocol getTaxesByIdUseCase;
  final UpdateTaxesStatusUseCaseProtocol updateTaxesStatusUseCase;
  final ReissueTaxBillTicketUseCaseProtocol reissueTaxBillTicketUseCase;

  TaxDetailsViewModel({
    required this.payWithLetsbankUseCase,
    required this.idTax,
    required this.getTaxesByIdUseCase,
    required this.updateTaxesStatusUseCase,
    required this.reissueTaxBillTicketUseCase,
  });

  @override
  Tax get tax => _tax;

  @override
  bool get isLoading => _isLoading ?? true;

  @override
  bool get isLoadingButton => _isLoadingButton ?? false;

  @override
  bool get hasOmieCash => _tax.enterprise?.omieCash ?? false;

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
  void getTaxesById() {
    _changeLoadingStatus(true);
    getTaxesByIdUseCase.execute(
      id: idTax,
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

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _setLoadingButton(bool isLoading) {
    _isLoadingButton = isLoading;
    notifyListeners();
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
    Future.delayed(const Duration(seconds: 1), () {
      onTapLetsbank?.call(_tax.id.toString());
    });

    payWithLetsbankUseCase.execute(
      id: _tax.id.toString(),
      failure: (error) {
        onFailureLetsbank?.call(error.description);
      },
      success: (_) {
        onSuccessLetsbank?.call();
      },
    );
  }
}
