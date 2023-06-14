import '../../../shared/models/fatura_model.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/utils/constants.dart';
import '../../client_flow/use_cases/update_client_use_case.dart';
import 'invoice_description_view_controller.dart';

class InvoiceDescriptionViewModel extends InvoiceDescriptionProtocol {
  String _description = '';

  final Fatura invoice;
  final UpdateClientUseCaseProtocol updateClientUseCase;

  InvoiceDescriptionViewModel({
    required this.invoice,
    required this.updateClientUseCase,
  }) : _description = invoice.client?.description ?? '';

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  String get invoiceDescription => _description;

  @override
  String get descriptionCounter => '${_description.length}/${Constants.maxCharacterTextField}';

  @override
  String get invoiceAmount {
    final amount = invoice.total ?? 0.0;

    return amount.toMoney();
  }

  @override
  void didTapNextStep() {
    _updateDefaultDescription();

    invoice.observation = _description;
    onTapNextStep?.call(invoice);
  }

  @override
  void updateDescription(String? description) {
    _description = description ?? '';

    notifyListeners();
  }

  void _updateDefaultDescription() {
    final defaultDescription = invoice.client?.description;
    if (_description == defaultDescription) return;

    invoice.client?.description = _description;
    updateClientUseCase.execute(client: invoice.client, id: invoice.client?.id);
  }

  @override
  bool get isDisabledButton {
    if (_description.isNotEmpty) {
      return false;
    } else {
      return true;
    }
  }
}
