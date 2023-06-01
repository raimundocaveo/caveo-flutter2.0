import '../../../shared/models/fatura_model.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import 'invoice_amount_view_controller.dart';

class InvoiceAmountViewModel extends InvoiceAmountProtocol {
  double _invoiceAmount = 0.0;

  final Fatura invoice;

  InvoiceAmountViewModel({required this.invoice});

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  String get invoiceAmount => _invoiceAmount.toMoney();

  @override
  void didTapNextStep() {
    invoice.total = _invoiceAmount;

    onTapNextStep?.call(invoice);
  }

  @override
  void updateInvoiceAmount(String amount) {
    _invoiceAmount = amount.toDoubleMoney();
    notifyListeners();
  }

  @override
  void amountCalculate() {
    final listOfServices = invoice.servicos ?? [];
    if (listOfServices.isEmpty) return;

    for (var service in listOfServices) {
      _invoiceAmount += service.valorServico ?? 0.0;
    }
  }

  @override
  bool get isDisabledButton => _invoiceAmount == 0;
}
