import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../models/invoice.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/utils/constants.dart';
import '../../client_flow/use_cases/update_client_use_case.dart';
import 'invoice_description_view_controller.dart';

class InvoiceDescriptionViewModel extends InvoiceDescriptionProtocol {
  String _description = '';
  String? _errorText;
  final bool _isEditing = true;

  bool isLoadingEditDescription = false;

  final Invoice invoice;
  final Localization l10n;

  final UpdateClientUseCaseProtocol updateClientUseCase;

  InvoiceDescriptionViewModel({
    required this.l10n,
    required this.invoice,
    required this.updateClientUseCase,
  }) : _description = invoice.client?.description ?? '';

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  String get invoiceDescription => _description;

  @override
  String? get errorText => _errorText;

  @override
  bool get isEditing => _isEditing;
  @override
  String get descriptionCounter => '${_description.length}/${Constants.maxCharacterTextField}';

  @override
  String get invoiceAmount {
    final amount = invoice.amount ?? 0.0;

    return amount.toMoney();
  }

  @override
  bool get isDisabledButton {
    if (_description.isEmpty || _hasMaxCharacter) {
      return true;
    } else {
      return false;
    }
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
    _validadeMaxCharacter();

    notifyListeners();
  }

  void _updateDefaultDescription() {
    final defaultDescription = invoice.client?.description;
    if (_description == defaultDescription) return;

    invoice.client?.description = _description;
    updateClientUseCase.execute(client: invoice.client, id: invoice.client?.id);
  }

  @override
  void updateNSFE(String? description) {
    setIsLoadingEditDescription(true);

    invoice.observation = description;

    updateClientUseCase.executeUpdateInvoice(
      invoice: invoice,
      success: (response) => {
        setIsLoadingEditDescription(false)
      },
      failure: (error) => {
        setIsLoadingEditDescription(false)
      },
    );
  }

  void setIsLoadingEditDescription(bool isLoading) {
    isLoadingEditDescription = isLoading;
    notifyListeners();
  }

  bool get _hasMaxCharacter => _description.length > Constants.maxCharacterTextField;

  void _validadeMaxCharacter() {
    if (_hasMaxCharacter) {
      _errorText = l10n.defaultCharacterLimitationInputError;
    } else {
      _errorText = null;
    }
  }
}
