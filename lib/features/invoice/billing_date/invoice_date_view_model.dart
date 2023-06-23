import '../../../support/extensions/double_formatter.dart';
import '../models/args_invoice_date.dart';
import 'invoice_date_view_controller.dart';

enum DateMode { now, future }

class InvoiceDateViewModel extends InvoiceDateProtocol {
  DateTime _currentDate = DateTime.now();
  DateMode _dateMode = DateMode.now;

  final ArgumentsInvoiceDate argumentsInvoiceDate;

  InvoiceDateViewModel({required this.argumentsInvoiceDate});

  @override
  DateMode get radioState => _dateMode;

  @override
  String get clientName => argumentsInvoiceDate.invoice.client?.name ?? '';

  @override
  String get invoiceAmount {
    final amount = argumentsInvoiceDate.invoice.amount ?? 0.0;

    return amount.toMoney();
  }

  @override
  void didTapNextStep() {
    argumentsInvoiceDate.invoice.expectedDate = _currentDate.toIso8601String();

    if (argumentsInvoiceDate.isEditable) {
      oTapEditView?.call(argumentsInvoiceDate.invoice.expectedDate ?? '');
    } else {
      onTapNextStep?.call(argumentsInvoiceDate.invoice);
    }
  }

  @override
  void didTapBillingNow(DateMode? dateMode) {
    _currentDate = DateTime.now();
    _dateMode = dateMode ?? DateMode.now;

    notifyListeners();
  }

  @override
  Future<void> didTapChooseDate(DateMode? dateMode) async {
    await showDatePicker?.call().then((value) => _currentDate = value);
    _dateMode = dateMode ?? DateMode.future;

    notifyListeners();
  }
}
