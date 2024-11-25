import '../../../models/invoice.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../client_flow/use_cases/update_client_use_case.dart';
import 'invoice_amount_view_controller.dart';

class InvoiceAmountViewModel extends InvoiceAmountProtocol {
  double _invoiceAmount = 0.0;

  final Invoice invoice;
  final bool isEditable;
  final UpdateClientUseCaseProtocol updateClientUseCase;

  InvoiceAmountViewModel({required this.invoice, required this.isEditable, required this.updateClientUseCase});

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  String get invoiceAmount => _invoiceAmount.toMoney();

  @override
  void didTapNextStep() {
    invoice.amount = _invoiceAmount;

    updateNSFE(_invoiceAmount);

    if (isEditable) {
      onPopWithResult?.call(invoice);
    } else {
      onTapNextStep?.call(invoice);
    }
  }



  @override
  void updateNSFE(double? amount) {
    invoice.amount = amount;

    updateClientUseCase.executeUpdateInvoice(
      invoice: invoice,
      success: (response) => {
        print('Success'),
      },
      failure: (error) => {
        print('Error'),
      },
    );
  }

  @override
  void updateInvoiceAmount(String amount) {
    _invoiceAmount = amount.moneyToDouble();
    notifyListeners();
  }

  @override
  void calculateAmount() {
    final listOfServices = invoice.services ?? [];
    if (listOfServices.isEmpty) return;

    for (var service in listOfServices) {
      _invoiceAmount += service.valorServico ?? 0.0;
    }
  }

  @override
  bool get isButtonDisabled => _invoiceAmount == 0;
}
